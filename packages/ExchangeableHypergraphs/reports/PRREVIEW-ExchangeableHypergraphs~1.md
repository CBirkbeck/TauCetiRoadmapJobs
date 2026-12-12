# Review of ExchangeableHypergraphs (pull request #5467 at 1be97fc)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the headline theorems of Layers 4 and 5 (the hypergraphon mixture, and dissociated = ergodic = extreme) can be stated at the pins but are absent from `Suggested.lean`, and its docstring does not name them. The mathematics of the rank-reduction route was recomputed and no false statement was found; the extension of the enrichment to every grade repairs a real gap in the source's proof. There are seven small corrections and three format notes, none blocking. Kallenberg's monograph could not be read, so its four locators are unverified, and one licence question is left for the human reviewers.

## R01 (P2) — The headline theorems of Layers 4 and 5 are statable at the pins but `Suggested.lean` states only the representation theorem

The Summary names three headline results: the representation theorem, the hypergraphon mixture for `k ≥ 1` (§5.2), and the coincidence of dissociated, ergodic and extreme laws with the samples of one hypergraphon (§§4.3, 5.2). `Suggested.lean` states the first (`exists_setArray`) and the Layer 2 machinery, and nothing of Layers 4 and 5; its module docstring lists what is stated, proved and admitted, and names no headline as not statable. An implementer who discharges every `sorry` has therefore not been tested against the theorems the roadmap exists for, nor against the compatibility of §5.3 that DenseGraphLimits asks for.

They are statable with three short definitions on the file's own carriers. The following was elaborated after the file, at the pins, with `sorry` the only warning (an `IsDissociated` on `KSet k → α`, with `Set.extremePoints ENNReal` over the exchangeable probability laws, elaborated the same way):

```lean
abbrev ProperFace (k : ℕ) := {a : Finset (Fin k) // 0 < a.card ∧ a.card < k}
noncomputable def sampleArray {k : ℕ} (W : I × (ProperFace k → I) → I) (e : KSet k)
    (u : SubsetIndex k → I) : Bool :=
  decide (localNoise e u Finset.univ < W (localNoise e u ∅, fun a => localNoise e u a.1))
theorem exists_hypergraphon_mixture {k : ℕ} (hk : 1 ≤ k) {ρ : Measure (KSet k → Bool)}
    [IsProbabilityMeasure ρ] (hρ : JointlyExchangeable ρ fun e x => x e) :
    ∃ W : I × (ProperFace k → I) → I, Measurable W ∧
      (∀ (π : Equiv.Perm (Fin k)) t v, W (t, fun a =>
        v ⟨a.1.map π.toEmbedding, by simpa [Finset.card_map] using a.2⟩) = W (t, v)) ∧
      (subsetNoise k).map (fun u e => sampleArray W e u) = ρ := by
  sorry
```

The smallest change: add the definitions of §4.1 and §5.2 that these statements need, and state, each with `sorry`, the hypergraphon mixture, the single-hypergraphon form for dissociated laws, and the equivalences of §4.3. For §5.3 (which needs a `Graphon I volume` built from `W`), either state it or say in the module docstring that it is not stated and what it lacks.

## C01 — Three items presented as results hold by unfolding the definitions

`unitIntervalCoding_perm` (§1.4, a "Prove" item) closes by `rw [hP]` and holds with any function in place of `unitIntervalCoding`; `viewThree_pair_eq` (§2.5) is congruence of a function on a subtype and uses nothing about the enrichment; `toThree_enrich_embedThree` is `rfl`. As targets they ask an implementer for nothing. They are reasonable sanity checks that the definitions line up: mark them as such in the README and the docstrings, rather than listing them among the things to prove.

## C02 — The supplier contracts give the wrong file for `jointArray` and `noiseMeasure`

Under "From Tau Ceti", `AldousHoover.jointArray` and `AldousHoover.noiseMeasure` are filed with `jointlyExchangeable_iff_exists_map_jointArray_eq` under `Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.lean`. At the pin the first two are declared in `Probability/Process/Array/AldousHoover/Basic.lean`; only the theorem is in the file named. Give the two definitions their own file.

## C03 — §5.3 uses three Tau Ceti declarations and one fact that the contracts and the layers do not name

The mixing-measure bullet applies `graphonMixtureLawEquiv.symm` to "its graph law". At the pin `graphonMixtureLawEquiv` takes an `InfiniteExchangeableGraphLaw`, and the lemma cited, `graphonMixtureLawEquiv_symm_eq_map_codingGraphon`, is stated through `graphLawOfArray`. None of these three names is in the `*Needs:*` line of §5.3 or in the supplier contracts, and no item says that the graph law of an exchangeable law on `KSet 2 → Bool` is exchangeable, which is what packages it as an `InfiniteExchangeableGraphLaw`. Add the three names, and one bullet in §5.3 for the exchangeability of the graph law.

## C04 — §3.1 cites Austin's Theorem 3.14 for more than it states

"is the law of a measurable symmetric graded coding … (Austin, Theorems 3.10 and 3.14, pp. 106 and 109)". Theorem 3.14 is for `k`-uniform laws only and asserts a measurable `f` with no symmetry; Theorem 3.10 is the kernel form. The graded, pointwise symmetric coding is this roadmap's own conclusion from its steps 1–6 (which do give it). Say so: for instance "Austin, Theorem 3.10, p. 106, in kernel form; the uniform coding without symmetry is his Theorem 3.14, p. 109".

## C05 — The hypergraphon mixture of §5.2 has a published statement that the README does not cite

The References table marks §§5.2–5.3 "Derived", and §5.2 carries no locator. The mixture theorem is Austin's Theorem 4.1, p. 126 (his form of the Elek–Szegedy theorem): a measurable `W` on `[0,1]^(2^k − 1)`, stated through cylinder probabilities, which is the same content as the threshold form here; his proof by noise outsourcing (Lemma 4.2, p. 127) is the route §5.2 describes. Cite it in §5.2 and in the table.

## C06 — The second Check of §2.3 is labelled with something it does not test

"Mutual independence is the content. For a fair bit `B` copied on all top sets, conditional independence fails for the variant conditioning only on the colours of the lower levels on the even vertices." The example shows that the reservoir colours must be conditioned on (with them, `B` is known and the copies are trivially independent); it does not separate mutual from pairwise independence, since already two copies of `B` are dependent. Relabel it ("The reservoir is needed"), or replace it by an example where pairs are conditionally independent and triples are not.

## C07 — The Summary states the representation pathwise; the theorems are in law

"these are exactly the arrays of the form `X_e = F((U_a)_{a ⊆ e})`" and "`e` is an edge exactly when `U_e < W(…)`". An exchangeable array on a probability space that carries no uniform variables is not of that form; §3.2 and §5.2 assert equality of laws, as the pull request description does ("has the law of"). Write "have the law of an array of the form" and "has the law of the hypergraph in which `e` is an edge when".

## N01 — Code-font names that are declared nowhere, and one Lean name the README does not use

`Layered.readAlong`, `embedUniform`, `enrichAlong`, `IsDissociated`, `hypergraphLanguage`, `toConfiguration`, `ProperFace`, `W.sample`, `W.toGraphon`, `toSimpleGraph` and `ofPair` are in code font but not in `Suggested.lean`, so a reader cannot tell a proposal from a declaration; conversely the file's `embedThree` is what the README calls `embedUniform` at arity three. Say that the former are proposed names (or declare them with R01), and use one name for the embedding. Tau Ceti's `JointlyExchangeable.exists_dissociated_coding` reads as a lemma about this roadmap's own `JointlyExchangeable`; a `TauCeti.Probability.` prefix would settle it.

## N02 — Twenty-seven declarations of `Suggested.lean` have no docstring

For example `card_map_le`, `tripleView_ofTriple`, `disjoint_even_odd`, the `measurable_*` family and `localToThree_perm`.

## N03 — A Check at `k = 0` would pin the dissociation convention of §4.1

At `k = 0` the array is one value, reading along any embedding returns it, and a law is dissociated exactly when it is a point mass; the three conditions of §4.3 then all say "point mass". The README uses this implicitly in the `k = 0` Check of §5.2.

## Questions for the author

- §0.2, third Check: which Tau Ceti declaration is "the i.i.d.-given-`U_∅` construction for sequences"? I found `map_volume_unitIntervalCoding` and the product-law coding beside it in `Probability/Kernel/Randomization.lean`, but no declaration that the phrase clearly names, so I could not check the claim.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 exchangeability, Checks | `k = 0`; `X_ab = U_a`, swap `(0 1)` | `KSet 0 = {∅}`, relabel = id; `{0,1}→{0,1}`, `{0,2}→{1,2}`: values `U_0`, `U_1` | true | none |
| §0.2 codings, Checks | flip coding; 3-cycle `1,2,3 ↦ 2,3,1` | given vertices `X_ab` i.i.d. uniform; `{12,13} ↦ {23,12}`, equal vs unequal a.s. | true | none |
| §0.3 red-pair | two triples sharing one pair | `1 − 1/8 = 7/8`; `1/2 + 1/2·(3/4)² = 25/32 = 50/64 ≠ 49/64`; Austin §3.6 p. 115 same values | true | none |
| §1.1 graded/layered | `n = 0` | `GradedArray 0` = one value; `Layered 0` = value × sequence | true | none |
| §1.2 graded codings | top function of `v univ` only | top entries read distinct top uniforms: i.i.d., independent of lower | true | none |
| §1.3 reading along an embedding | sequence `X_1 = true` only | `evenRestrict` reads `X_{2m}`: all `false` ≠ original | true | none |
| §1.4 `Enriched`, `enrich` | `i = 0`; `i ≤ j`; elaborated type | `KSet (↑↑j − ↑i)`: ℕ-subtraction, `i + (j − i) = j`; level 0 = whole reservoir array | intended object | none |
| §2.1 local tail lemma | map `r m ↦ r (g m)`, fixing the rest | injective; sends (colour, view over `r`) to (colour, view over `g.trans r`); projection with equal norm is identity | true | none |
| §2.2 locality, `exists_localKernel` | `n = 0`; swap `τ`; symmetrisation by `τ∘e.enum = e.enum∘π` | `a ∩ e₀ ⊊ e₀` since `|a| ≤ n`; three equalities hold; `n = 0` is de Finetti | true | none |
| §2.3 relative independence | `e_j ≠ e₁` | `|e_j ∩ e₁| ≤ n`, recorded at that subset; matches Austin Prop. 3.12 p. 107 | true | C06 |
| §2.4 rank reduction | constant bit `B`, kernel `δ_{1−B}` | sampled form: all `1−B` =ᵈ all `B`; joint law: `(B, 1−B) ≠ (B, B)` | true; proved in Lean from §§2.2–2.3 | none |
| §2.5 arity three | `{a,b,c}`, `{a,b,d}` | same subtype point `e.erase` | true by congruence | C01 |
| §3.1 graded representation | `n = 0`, `n = 1`; symmetry under `π` | `π∘enum_b = enum_{πb}∘σ`, absorbed by symmetry of lower level; view ↦ `view.perm π` | true | C04 |
| `exists_setArray` (§3.2) | `k = 0` | `Finset (Fin 0) = {∅}`; `F v = c (v ∅)`, any law of one value | true | none |
| §3.3 arity two | `i < j`, `i > j` | `jointArray F' (i,j) = F'(g,U_i,U_j,U_{s(i,j)})`; `i > j` by symmetry of `F` | true | C02 |
| §4.1 dissociation | `k = 0`; coding without `U_∅`, `k ≥ 1` | `k = 0`: value independent of itself iff point mass; disjoint index sets for `k ≥ 1` | true | N03 |
| §4.3 equivalences | `k = 0`; constant fair bit | all three = point mass; fair bit = ½δ₀ + ½δ₁ not extreme | true | R01 |
| §5.1 encoding | `(1,1,2)`, `k = 0` | not injective → false; nullary relation, windows `0 + 0` | true | none |
| §5.2 hypergraphons | `k = 0`, `k = 1`, red-pair `W` | `k = 0`: fair bit, not dissociated; `k = 1`: `W = p`, i.i.d. Bernoulli(`p`); `W ∈ {0,1}`, `U_e < 1` a.s. | true | R01, C05 |
| §5.3 graphs | strictness at pin | sampler `u s(i,j) < edgeFactor`, `graphonCoding`: `t < W x y`, both strict | true | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | Exchangeability, Layer 8 | yes (Completed) | yes: names exchangeable arrays and Aldous–Hoover, no statements | context only |
| §5.3, Downstream consumers | DenseGraphLimits, Layer 9b | yes (Completed) | yes: asks the generic theorem for the same graph laws and mixing measure | context only |

- Source locators checked against the text: 11 in Austin 2008 (Defs 3.7–3.9, Thms 2.9, 3.10, 3.14, 4.1, Lemmas 3.11, 4.2, Props 3.12, 3.13, §3.6; printed page = file page + 79), 1 in Diaconis–Janson (Theorem 5.3).
- Library declarations opened at the pin: 29 Tau Ceti names of the contracts (all found; two in another file, C02) and 11 Mathlib names.
- Cross-roadmap citations resolved: 2 (table above). No supplier roadmap is cited in a `*Needs:*` line.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `declaration uses sorry` warnings and nothing else; `#print Enriched` and `#check` of `enrich`, `exists_localKernel` compared with the README.
- One-tactic probes: `unitIntervalCoding_perm` by `rw [hP]`, `toThree_enrich_embedThree` by `rfl` (C01).
- Downstream use: representation theorem, 4 clauses: `KSet`, `JointlyExchangeable` → §0.1; `subsetNoise`, `setArray`, `IsSymmetric` → §0.2; standard Borel → Mathlib; existence → §3.2, in Lean.
- Downstream use: hypergraphon mixture, 4 clauses: `ProperFace`, sample → §5.2 (not in Lean, R01); `1 ≤ k` → §5.2; exchangeability → §0.1; mixture → §§3.2, 4.2. Downstream use: graph compatibility, 5 clauses: `W.toGraphon`, `toSimpleGraph` → §5.3; `infiniteSampleLaw`, `graphonCoding` → Tau Ceti; `graphonMixtureLawEquiv`, `InfiniteExchangeableGraphLaw`, `graphLawOfArray` → Tau Ceti but unnamed (C03); comparison → §3.3.

Overlap check: read DenseGraphLimits, Exchangeability, RandomGraphs; nothing shared (graph laws and graphon mixtures: DenseGraphLimits; sequences: Exchangeability; arrays on `k`-sets and hypergraphons: this roadmap). Tau Ceti's `Combinatorics/Hypergraph` is finite regularity, a different object. The heads of the open revision that touches those three roadmaps were searched by keyword only.

Source independence: 8 passages compared with 2 sources, none shared (longest run 3 words); largest share Austin 2008, 20 of 25 locators; contents compared with Austin 2008: independent (Layers 1–3 all rest on its §3.3, in the order the `*Needs:*` lines of §§2.1–2.4 and 3.1 force; Layers 0, 4, 5 have no counterpart section). Kallenberg 2005 could not be read.

Research link: The headline is the Hoover–Kallenberg representation in the form of Austin (2008, Theorems 2.9, 3.14), and §5.2 is the Elek–Szegedy hypergraph limit object as Austin's Theorem 4.1; §5.3 meets Diaconis–Janson (2008, Theorem 5.3). Rests on the sources read.

## Not verifiable

- Kallenberg 2005, Theorem 7.15 and §7.4, p. 318 (§0.2), Theorems 7.15 and 7.22 (§3.2), Corollary 7.23 and §7.6 (scope): the book is behind the publisher's paywall and no legal copy was found; cited by locator only.
- Kallenberg 1992, Hoover 1979, Aldous 1981: listed in the References without a locator; not opened.

Automatic checks set aside as false positives: two names reported as claimed declarations of this roadmap are Tau Ceti theorems that exist at the pin; they were matched to this roadmap because it declares a predicate of the same short name.

## Source issues

- **Gap** in Austin 2008 at proof of Proposition 3.12, p. 107: the source says the tested cylinders involve colours of every rank on sets meeting the reservoir, and are measurable for its σ-algebra; it should be that the σ-algebra, as defined on pp. 106–107, records only top-rank colours through the reservoir, so it must be enlarged to every rank; affects the proof.

## For the human reviewers

- Licence: the README's References name the public repository `cameronfreer/graphon` as related formal work (by the pull request's author); `Suggested.lean` was not compared with it.
- Not tested: Kallenberg 2005 (4 of 25 locators) could not be read; wording and locators were not checked against it.
