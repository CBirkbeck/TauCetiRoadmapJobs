# Review of ExtensionsAndCocyclesOfMeasurePreservingSystems (pull request #7210 at f3055c9)
**Verdict:** accepted

**Summary.** Accepted: the one change since the last review, ten lines of `Suggested.lean`, makes the realization theorem of §0.1 say what the README item says (a compact metrizable factor, an action by homeomorphisms, equivariance at every point), and the strengthened statement was checked on the README's own construction. The title and description agree with this head. There is no finding and no small correction; three format notes of the previous review stand, none blocking. Host–Kra 2005, the source cited most, is still unread, which is left to the human reviewers.

## N01 — The third Check of §0.1 should say "sum modulo 2"

On `Bool × Bool` (line 145) the sum of the coordinates read in `ℕ` takes three values with masses `1/4, 1/2, 1/4`, and the Check's "two points of mass `1/2`" then fails; it holds for the sum in `Bool`.

## N02 — The overview's dichotomy sentence names a σ-algebra on `X` for a subset of `X × X`

Lines 24–26 say an invariant set of the self-joining is measurable "with respect to the maximal compact extension of `Y` in `X`"; §2.4 states it for the product of that σ-algebra with itself. Say "the product of the maximal compact extension with itself".

## N03 — `IsQuasiCoboundary` is used by no statement of `Suggested.lean`

The file's docstring says it keeps only the definitions its theorems need; this one (line 133) is needed by none. Drop it from the file, or state a target that uses it (the weak-mixing criterion of §3.1 would).

## Previous findings

The previous review, of `e29f8b0`, had no finding (R); its remarks, at this head:

- C01 — repaired: `exists_factorMap_comap_eq` now binds `TopologicalSpace Y`, `CompactSpace Y`, `MetrizableSpace Y`, `BorelSpace Y`, `ContinuousConstSMul Γ Y` and the clause `∀ (g : Γ) (x : X), π (g • x) = g • π x`; its docstring says so.
- N01 — not repaired: line 145 still reads "the sum of the coordinates". Written again as N01.
- N02 — not repaired: lines 24–26 unchanged. Written again as N02.
- N03 — not repaired: `IsQuasiCoboundary` (line 133) is still used by no statement. Written again as N03.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 0.1 realization (`exists_factorMap_comap_eq`), new clauses | README route: `Y = Γ × ℕ → Bool`, `(h•ω)(g,n)=ω(gh,n)`, `π x (g,n)=[g•x∈A_n]` | `π(h•x)(g,n)=[gh•x∈A_n]=(h•πx)(g,n)` at every `x`; shift continuous coordinatewise; `Y` compact, metrizable, Borel, standard Borel by instances (probe elaborates) | holds | none |
| same, `comap π = 𝓐 mod μ` | generators `{ω(g,n)=true}` | preimage `(g•·)⁻¹A_n`, a.e. equal to an `𝓐`-set by `preimage_smul`; `A_n = π⁻¹{ω(1,n)=true}` generate `𝓐` mod `μ` | holds | none |
| same, degenerate | `𝓐 = ⊥`; trivial `Γ`; consistency of the two structures on `Y` | `A_n ∈ {∅, X}` mod `μ`, `ν` a point mass, both inclusions hold; `Y = ℕ → Bool`; `BorelSpace` ties the bound σ-algebra to the topology, so `StandardBorelSpace` and `MeasurableConstSMul` follow | holds | none |
| same, against README lines 110–115 | clause by clause | compact metrizable ↔ `CompactSpace`, `MetrizableSpace`; homeomorphisms ↔ `ContinuousConstSMul` for a group; pointwise equivariance ↔ new clause; `π⁻¹(Y)=𝓐 mod μ` ↔ `EqModNull` | README = Lean | none |

The rows for the untouched statements stand as in the previous review, of `e29f8b0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassicalErgodicTheory §0.1 | yes, this head (`### 0.1 Factors and isomorphism mod 0`) | yes: factor maps, isomorphism mod 0 | the changed Lean statement belongs to this section; its *Needs:* line is unchanged |

- Source locators checked against the text: 0 new (the diff changes no locator and no sampled target; the realization item of §0.1 carries a route, not a source locator).
- Library declarations opened at the pin: `TauCeti.IsFactorMapSMul` (`TauCeti/Dynamics/Ergodic/Action/Factor.lean`: measure-preserving and almost-everywhere equivariance, so the new pointwise clause is not implied by it); Mathlib `ContinuousConstSMul` (`Mathlib/Topology/Algebra/ConstMulAction.lean`).
- Probe: a separate test file defining the shift on `Γ × ℕ → Bool` elaborates `CompactSpace`, `MetrizableSpace`, `BorelSpace`, `StandardBorelSpace` by instance search and `ContinuousConstSMul` by `continuous_pi`, with no error.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.
- Automatic checks: all passed at this head. No change outside the pull request's own six folders.
- Pull request text: the title and each sentence of the description were read against the head. Three roadmaps added and three adjusted (13 files); the paragraph on this roadmap matches its 25 sections; the sentences on GowersUniformityNorms, ClassicalErgodicTheory and LocallyCompactAbelianGroups match their diffs (including `continuous_subtypeVal`), and no heading of those three changes. The change since `e29f8b0` strengthens one Lean statement and alters nothing the text states.

Overlap check: read ClassicalErgodicTheory, SubadditiveAndMultiplicativeErgodicTheorems, PolynomialOrbitsAndCubeGroups; factor maps, joinings, relative weak mixing and the spectral Halmos–von Neumann theorem are shared, owned by ClassicalErgodicTheory and cited here; nothing else is shared.

Source independence: changed passages only: 1 passage compared (the new docstring of `exists_factorMap_comap_eq`, against the README's own item; it cites no source), none shared; largest share HK05 (Host–Kra 2005), about 15 of 58 locators; its contents could not be read, so the comparison of contents was not made; no layer added, removed or reordered.

Research link: Layer 4 is the Furstenberg–Zimmer structure theory behind Furstenberg's ergodic proof of Szemerédi's theorem (Furstenberg 1977); Layers 0–3 (cocycle cohomology, Moore–Schmidt, the Kronecker factor) are inputs to Host and Kra's structure theorem (Host–Kra 2005, Appendix C). Rests on the README's references and on Jamneshan–Tao (Moore–Schmidt) §1.

Scope: mainstream mathematics — headline targets in Zimmer, Illinois J. Math. 20 (1976), two papers; Mackey, Illinois J. Math. 8 (1964); Host–Kra, Ann. of Math. 161 (2005); Moore–Schmidt, Proc. LMS 40 (1980). Venues verified from DOI landing pages (Project Euclid, Annals) and the Jamneshan–Tao bibliography; no source author matches kim-em.

## Not verifiable

- Nothing new: the changed passage cites no source. The texts the previous review could not read (Host–Kra 2005 and 2018, Zimmer's two papers, Mackey 1964, Halmos–von Neumann 1942, Moore–Schmidt 1980, Glasner 2003, Furstenberg 1977 and 1981) were not tried again.

## Source issues

- none

## For the human reviewers

- Not tested: Host–Kra 2005, the source with the largest share of locators (about 15 of 58), could not be read (no host in a licence class), so its wording and its table of contents were not compared with the README.
