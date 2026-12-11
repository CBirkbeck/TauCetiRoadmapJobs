# Review of FiniteGraphConnectionEnergies (pull request #5421 at 467e645)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both about what is stated rather than about wrong mathematics. Every identity, constant and example I could compute from the README is correct (the factor 1/8, the budget, the values 1 and 25, the holonomy descriptions of both kernels), but the README never writes its theorems out with their hypotheses, and `Suggested.lean` states none of them: its five declarations are proved identities about free ring and norm variables, while the normality criterion is statable on Mathlib's matrices at the pins. There are four small corrections and three format notes. The scope (the only source is an unrefereed deposit by the author, which I could not read) is left to the human reviewers.

## R01 (P2) — `Suggested.lean` states none of the roadmap's headline theorems, although they are statable at the pins

The file is the roadmap's acceptance test, and as it stands a library that proved nothing about graphs, block matrices or Frobenius energies would pass it. Its five declarations (lines 21–58) are identities in an arbitrary star ring and in an arbitrary real inner product space; none mentions a graph, a block matrix or a unitary link, and all five are already proved, so nothing is left to test.

The headlines of the README are: (a) `‖HH* − H*H‖² = 8·E₋` and `‖H² − (H*)²‖² = 8·E₊` (Layer 1, steps 1–2); (b) `E₋ + E₊ = 2·Σ_v deg(v)·‖D_v‖²` (step 3); (c) `H` is normal iff the field is parallel, and `H²` is Hermitian iff it is anti-parallel (step 4); (d) on a connected graph the parallel fields are the common fixed points of the based loop transports (Layer 2). All carriers exist: `SimpleGraph`, `Matrix.blockDiagonal`, `Matrix.IsHermitian`, `Matrix.unitaryGroup`, `IsStarNormal`, `SimpleGraph.Walk`, and the Frobenius norm of Mathlib and of Tau Ceti's `TauCeti.Analysis.Matrix.Frobenius`. For instance this statement of (c) elaborates against `import Mathlib` at the pin, with `sorry` as its only warning:

```lean
theorem normal_iff_parallel {V n : Type*} [Fintype V] [DecidableEq V] [Fintype n] [DecidableEq n]
    (G : SimpleGraph V) (D : V → Matrix n n ℂ) (hD : ∀ v, (D v).IsHermitian)
    (A : V → V → Matrix n n ℂ) (hA : ∀ i j, A j i = -(A i j)ᴴ)
    (hU : ∀ i j, G.Adj i j → A i j ∈ unitaryGroup n ℂ) (h0 : ∀ i j, ¬ G.Adj i j → A i j = 0) :
    IsStarNormal (blockDiagonal D + of fun (p q : n × V) => A p.2 q.2 p.1 q.1) ↔
      ∀ i j, G.Adj i j → D i = A i j * D j * (A i j)ᴴ := sorry
```

The smallest repair: state (a)–(d) on these carriers, each with `sorry`, with the few definitions they need (the assembled matrix, the two energies), and add the module docstring saying which headline, if any, is not statable and what it lacks. The five present identities are dealt with in C01.

## R02 (P2) — The README names its results but does not state them: the objects, the hypotheses and the conclusions of Layers 1 and 2 are left to the reader

An implementer cannot write the theorems from the text, and I could only check the mathematics by reconstructing the statements. Going through the two statements the roadmap exists for (the energy identities with the normality criterion, and the kernel theorem), these clauses have no provider:

- the coefficient field and the block size: the Summary says "a Hermitian matrix at each vertex" (line 3); nothing says the matrices are complex `n × n` with one `n` for all vertices, which the products `AᵢⱼXAᵢⱼ*` need;
- the class of graphs: the zero diagonal blocks and "one orientation of each edge" (line 7) fit a simple graph; the text does not say so, nor that the vertex set is finite with decidable adjacency;
- the definition of `E₋` and `E₊`: line 11 defines them "by summing the squared Frobenius norms of the difference and sum", without saying over what the sum runs. Only with one term per undirected edge is the scale 1/8 of step 2 right; a sum over both orientations would give 1/16. (With one term per edge I get `‖HH* − H*H‖² = 4·‖AD − DA‖² = 8·E₋`, and on the example of line 18 the two norms squared are 8 and 200, so 1 and 25.)
- the conclusions of step 4: "Deduce parallel and anti-parallel criteria" names two theorems and states neither. Presumably: `H` is normal iff `Dᵢ = UᵢⱼDⱼUᵢⱼ*` on every edge, and `H²` is Hermitian iff `Dᵢ = −UᵢⱼDⱼUᵢⱼ*` on every edge;
- the anti-parallel kernel in Layer 2 (line 22): "weight transport along each path by minus one to the power of its length" describes a construction and no statement. The statement I could verify is: evaluation at the base vertex identifies the anti-parallel fields with the Hermitian `X` fixed by `(−1)^(length γ)·T_γ` for every closed walk `γ` at the base vertex (on a triangle with `n = 1` this forces `X = 0`; on a single edge it gives the line `d₁ = −d₂`, and then `H² = (d² − 1)·I` is Hermitian);
- the use of GraphSpectra: line 26 says the roadmap reuses its "scalar Laplacian and signless form", but no statement here uses either. The connection is true and is worth a line: for `n = 1` the transport is trivial and `E₋ = dᵀLd`, `E₊ = dᵀQd`, the quadratic forms of GraphSpectra 1.1.

The repair is to write each of these as a sentence with its hypotheses at the place where it is now only named; no reorganisation is needed, and the proof routes already in the text can stay as they are.

## C01 — The five declarations of `Suggested.lean` ask an implementer for nothing

They are proved in the file, and each is a one- or two-step consequence of the library: `skew_reverse_mul` closes by `simp [hU]`; the two star-ring expansions by rewriting with the hypotheses and `noncomm_ring`; `edge_energy_add` is Mathlib's `parallelogram_law_with_norm` after substituting `hY`; `energy_add_endpoint_budget` is its sum over a finite set, with `src`, `dst`, `transport` arbitrary functions tied to no graph. As lemmas on the proof route they belong in the README (they are steps 1 and 3 of Layer 1, where they are already described). If you keep any as a sanity check, say so in its docstring.

## C02 — The Ihara zeta roadmap does not own a twisted Bass formula, and the "follow-up examples" have no owner

Line 28 says "The twisted Bass extension belongs to the adjacent Ihara zeta roadmap", and the description repeats it. IharaZetaFunction's scope lists "weighted graphs, coverings, Artin–Ihara L-functions" under "Not treated here", so a reader who follows the link finds nothing. Say instead that the twisted Bass formula is outside this roadmap and is not planned by any roadmap. The same holds for "Projector and arithmetic applications remain follow-up examples": name what is meant and say it is outside this roadmap, or drop the sentence.

## C03 — The scope paragraph describes the state of a prototype and sends the reader to another repository for the proof routes

Line 26: "The checked prototype proves the two star-ring expansions … remaining milestones with proof routes in the companion." A roadmap is timeless and self-contained: what is "remaining" is every target, and a route that an implementer needs is named in the README with its inputs. Replace the two sentences by what the roadmap owns (the assembly, the block computation, the incidence count, the walk transport and the two kernel theorems), and keep the companion as a reference only.

## C04 — The single locator "§§1–3 and Appendix B" covers every result

No statement carries a locator of its own, so nobody can find where the source proves, say, the factor 1/8 or the anti-parallel kernel. Give the theorem or equation number of the source at each claim. I could not read the source (see below), so I do not know its numbering.

## N01 — Layer headings and targets are not in the form the tools read

The headings read "Layer 1. Compute …"; the house form is `## Layer 1: <title>` with numbered `### 1.1 <topic>` subsections for the targets, which is what the tools that count and sample targets look for (they found no target here).

## N02 — `Suggested.lean` has no module docstring

The file opens with a copyright header and goes straight to the declarations. The house form is one module docstring ("…: target signatures") saying that the README is the roadmap and which headlines are stated or not statable.

## N03 — The walk transport of Layer 2 has neighbours in the library that the supplier paragraph does not mention

Tau Ceti has `SimpleGraph.Walk.holonomy` (`TauCeti.Combinatorics.SimpleGraph.Cohomology.Holonomy`), for cochains with values in a commutative group, and CoboundaryExpansion owns group-valued 1-cochains with `α v u = (α u v)⁻¹` and their holonomy around triangles. Neither gives the product along walks in a non-commutative group that Layer 2 needs, so there is no duplication; one clause saying how the transport here differs would save a reader the search.

## Questions for the author

- Is there a refereed source for the identities of Layer 1 or the kernel theorems of Layer 2 (the literature on connection Laplacians of graphs would be the natural place)? I could not read the cited deposit, so I do not know what it cites.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `HH* − H*H = 2(AD − DA)` (Layer 1, step 1) | `H = D + A`, `H* = D − A`; scalar edge `D = diag(2,3)` | expansion: `2AD − 2DA`; matrix: `[[0,2],[2,0]]` both sides | true | none |
| `H² − (H*)² = 2(DA + AD)` (step 1) | same edge | `[[0,10],[−10,0]]` both sides | true | none |
| scale 1/8 (step 2) | scalar edge; general block `(i,j)` | block `(UDⱼU* − Dᵢ)U`, two blocks per edge: `‖[H,H*]‖² = 8·Σ_edges`; 8/8 = 1, 200/8 = 25 | true if the sum is per undirected edge | R02 |
| example energies 1 and 25 (line 18) | `D = diag(2,3)` | `(2−3)² = 1`, `(2+3)² = 25` | true | none |
| budget (step 3) | scalar edge; edgeless graph | `1 + 25 = 26 = 2(1·4 + 1·9)`; edgeless: `0 = 0` | true | none |
| edge reversal invariance (line 11) | conjugate by `U*` | `‖Dᵢ ∓ UDⱼU*‖ = ‖Dⱼ ∓ U*DᵢU‖` | true | none |
| skew assembly is skew-Hermitian; `AⱼᵢAᵢⱼ = −I` (line 7) | block `(i,j)` of `A*` | `(Aⱼᵢ)* = −Uᵢⱼ`; `−U*U = −I` | true | none |
| reverse transport is the inverse (line 7) | `X ↦ U*XU` | composite with `X ↦ UXU*` is the identity | true | none |
| normal iff parallel (step 4) | scalar edge `d₁ = d₂`; edgeless | `E₋ = 0` iff every block of `AD − DA` vanishes; `H` Hermitian when edgeless | true, unstated | R02 |
| `H²` Hermitian iff anti-parallel (step 4) | single edge `D = diag(d, −d)` | `H² = (d² − 1)·I`; `E₊ = 0` | true, unstated | R02 |
| parallel kernel = fixed points of loop transports (Layer 2) | `n = 1`, connected | transport trivial; kernel = constant fields, dimension 1 on both sides | true | none |
| anti-parallel kernel (Layer 2) | triangle, `n = 1`; single edge | triangle: odd loop gives `X = −X`, kernel 0; edge: line `d₁ = −d₂` | true as reconstructed, unstated | R02 |
| bipartite sign change exchanges energies (Layer 2) | single edge `diag(2,3) → diag(2,−3)` | `E₋: 1 → 25`, `E₊: 25 → 1` | true | none |
| `n = 1` reduction to GraphSpectra 1.1 | `U` arbitrary, `n = 1` | `E₋ = Σ(dᵢ − dⱼ)² = dᵀLd`; `E₊ = dᵀQd` | true, not in README | R02 |
| `self_commutator`, `square_sub_star_square` | read proof; rerun with `simp` + `noncomm_ring` | closes | padding | C01 |
| `skew_reverse_mul` | `simp [hU]` | closes in one tactic | padding | C01 |
| `edge_energy_add`, `energy_add_endpoint_budget` | compared with `parallelogram_law_with_norm` | same identity after `hY`; free `src`, `dst`, `transport` | padding | C01 |
| normality criterion on Mathlib carriers | scratch statement of R01 | elaborates, `sorry` the only warning | statable | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Suppliers and scope | GraphSpectra (no section) | on main, 1.1 | yes for `L`, `Q` and their quadratic forms; no statement here uses them | R02, last item |
| Suppliers and scope | IharaZetaFunction (no section) | on main | no: twisted or weighted variants are "Not treated here" | C02; not a supplier citation |

- Downstream use: energy identities and normality criterion, 7 clauses: finite simple graph → Mathlib `SimpleGraph`; complex `n × n` Hermitian vertex fields → no provider (R02); unitary links and skew assembly → Conventions; `H = D + A` → Layer 1; `E₋`, `E₊` → Layer 1, index set missing (R02); Frobenius norm and unitary invariance → Tau Ceti `Matrix.frobenius_norm_conj_unitary`; criteria → no provider (R02).
- Downstream use: kernel theorem, 4 clauses: connected graph with base vertex → Layer 2; walk transport → Layer 2 (Mathlib `SimpleGraph.Walk`); parallel kernel statement → Layer 2; anti-parallel statement → no provider (R02).
- Source locators checked against the text: 0 of 1 (the source could not be read).
- Library declarations opened at the pin: `Matrix.frobenius_norm_conj_unitary` and `Matrix.frobenius_norm_sq_conj_unitary` (`TauCeti/Analysis/Matrix/Frobenius.lean`), `SimpleGraph.Walk.holonomy` (`TauCeti/Combinatorics/SimpleGraph/Cohomology/Holonomy.lean`), `parallelogram_law_with_norm`, `Matrix.blockDiagonal`, `IsStarNormal` (Mathlib, through the scratch statement).
- Cross-roadmap citations resolved: 2 (GraphSpectra and IharaZetaFunction, both on main).
- Elaboration: `Suggested.lean` elaborates at Lean 4.37.0-rc1, Mathlib `9a422c5b`, Tau Ceti `f98bd9c3` with no warning and no `sorry`; `#check` types of all 5 declarations compared with the file, no binder lost. No `set_option`, no sorried data.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: two form checks failed (layer heading form, no numbered targets), both real, N01.
- The description agrees with the head except for the sentence on the twisted Bass extension (C02).
- Overlap check: read ProjectorGeometryAndQuantumGeometricTensor, CoboundaryExpansion, ExpanderGraphs; nothing shared (CoboundaryExpansion owns group-valued cochains and triangle holonomy on 2-complexes, not walk transport of matrix fields; see N03).

Source independence: 0 passages compared with 0 sources; largest share Beasley, *Non-Normality Is Connection Energy*, 1 of 1 locators; its text and table of contents could not be read, so wording and arrangement were not compared.

Research link: none found. The README cites only an unrefereed deposit and its Lean companion; it names no published result that states, needs or uses its headline targets.

## Not verifiable

- Beasley, *Non-Normality Is Connection Energy*, v15, §§1–3 and Appendix B: the deposit is on a host the sources service does not classify, so it was not fetched; no locator was checked against it.
- The Lean companion repository: not opened; whether `Suggested.lean` is adapted from `NonNormality/Opposite.lean` was not compared.

## Source issues

- none

## For the human reviewers

- **Scope.** The only sources are a Zenodo deposit (v15) by the pull request's author and the author's own Lean repository (README lines 32–33); no refereed source is cited, and I found none naming these energies.
- **Licence.** The deposit's host is in no licence class of the sources service. `Suggested.lean` carries a personal copyright header (lines 1–5) and the README says the statements come from the companion repository, whose licence I did not read.
- **Not tested.** The source with all the locators could not be read: wording and arrangement were not compared with it.
