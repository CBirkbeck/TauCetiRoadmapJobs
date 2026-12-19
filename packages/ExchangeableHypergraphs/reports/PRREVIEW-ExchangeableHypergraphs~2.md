# Review of ExchangeableHypergraphs (pull request #5467 at 2bab342)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the headline theorems of Layers 4 and 5 are now stated in `Suggested.lean`) and all of its small corrections and format notes, and the full re-review found no false statement, no unowned prerequisite and no supply defect. The new statements of Layers 4 and 5 were recomputed at `k = 0, 1, 2` and against the Tau Ceti declarations they are written against. There are two small corrections and three format notes, none blocking. Kallenberg's monograph could not be read, so its locators stay unverified, and one licence question is left for the human reviewers.

## C01 — §5.2 attributes a symmetric `W` to Austin's Theorem 4.1, which asserts no symmetry

"There is a measurable symmetric `W : I × (ProperFace k → I) → I` … This is Austin's form of the Elek–Szegedy theorem (Theorem 4.1, p. 126), stated there through cylinder probabilities". Theorem 4.1 gives a measurable `W` on `[0,1]^(2^k − 1)` and says nothing of symmetry (Austin 2008, its text, lines 2615–2617). The symmetry is this roadmap's own, and it does follow: `W` is obtained from the symmetric coding of §3.2 by integrating out the top uniform, which the position permutations fix. Say so, as §3.1 now does for Theorem 3.14: for instance "…stated there through cylinder probabilities and without symmetry; the symmetry comes from §3.2".

## C02 — The hypothesis `1 ≤ k` is not needed by the two existence statements that carry it

The third Check of §5.2 says "The hypothesis `1 ≤ k` is needed" and shows it for one claim: the sample of a single hypergraphon is not dissociated at `k = 0`. The two theorems that take `hk : 1 ≤ k` in `Suggested.lean`, `exists_hypergraphon_mixture` and `IsDissociated.exists_hypergraphon`, hold at `k = 0` as written. There `ProperFace 0` is empty and `sampleArray W ∅ u = decide (u ∅ < W (u ∅, _))`; for a law with `ρ(true) = p`, the family `W (t, _) = 1` for `t < p` and `0` otherwise gives `u ∅ < W` exactly when `u ∅ < p`; a dissociated law has `p ∈ {0, 1}` and the constant `W = p` works. Scope the Check to what it shows ("needed for the dissociation of single-hypergraphon samples; the two existence statements also hold at `k = 0`, where they say nothing about hypergraphs"), and keep or drop `hk` in Lean as a convention.

## N01 — The six admitted theorems of Layers 4 and 5 are not named in the README

`tfae_isDissociated`, `exists_hypergraphon_mixture`, `IsDissociated.exists_hypergraphon`, `map_comap_map_toSimpleGraph`, `map_toSimpleGraph_sampleArray` and `graphonMixtureLawEquiv_symm_graphLaw` appear only in the Lean file, while §§2.2–3.2 name theirs; so do `exchangeableLaws`, `graphLaw` and `pairArray`. Naming each at its bullet in §§4.3, 5.2 and 5.3 lets a reader match prose to statement.

## N02 — Three Tau Ceti theorems are written without their namespace

`map_volume_unitIntervalCoding`, `map_prod_infinitePi_eq_of_ae_map_eq` and `jointlyExchangeable_iff_exists_map_jointArray_eq` are `TauCeti.Probability.*` at the pin; bare, they read as names this roadmap declares. The contracts also omit `TauCeti.DenseGraphLimits.graphOfArray` and `measurable_graphOfArray`, through which `toSimpleGraph` is defined.

## N03 — The `*Needs:*` line of §3.1 omits §1.4

Steps 2, 5 and 6 of §3.1 use `LayeredExchangeable.map_enrich`, `unitIntervalCoding_perm` and `Enriched.orig`, all of §1.4; the line lists §§1.1–1.2 and 2.4 only (§1.4 is reached through §2.4).

## Verified sound

Previous review, finding by finding:

- R01 (headlines of Layers 4 and 5 absent from `Suggested.lean`): repaired. The file now states `tfae_isDissociated`, `exists_hypergraphon_mixture`, `IsDissociated.exists_hypergraphon` and the three statements of §5.3, on `IsDissociated`, `ProperFace`, `sampleArray`, `toSimpleGraph`, `graphLaw`; the module docstring lists them under "Admitted".
- C01 (three items hold by unfolding): repaired; §1.4 and §2.5 list them as Checks ("It holds by rewriting with the symmetry", "by `rfl`", "by congruence") and the docstrings say "A sanity check".
- C02 (file of `jointArray`, `noiseMeasure`): repaired; "`Probability/Process/Array/AldousHoover/Basic.lean`", where both are declared at the pin.
- C03 (§5.3 names and the exchangeability of the graph law): repaired; the `*Needs:*` line names `InfiniteExchangeableGraphLaw`, `graphLawOfArray`, `graphonMixtureLawEquiv`, and the bullet "the graph law is exchangeable" is added.
- C04 (Theorem 3.14 over-cited): repaired; "the uniform coding without symmetry is his Theorem 3.14 (p. 109). The graded, pointwise symmetric coding is the conclusion of steps 1–6 below."
- C05 (Theorem 4.1 uncited): repaired; cited in §5.2 and the table (its symmetry: C01 above).
- C06 (Check label of §2.3): repaired; "The reservoir is needed … already two copies of `B` are dependent given them."
- C07 (Summary pathwise): repaired; "have the law of an array of the form".
- N01–N03: repaired; the Conventions list the proposed names, every declaration has a docstring, and §4.1 has the `k = 0` Check.
- Question on §0.2: answered; the Check names `Measure.map_prod_infinitePi_eq_iidMixtureLaw`, whose statement at the pin is the one described.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.2 codings, Checks | flip coding; 3-cycle `1,2,3 ↦ 2,3,1`; `k = 1` | given vertices `X_ab` i.i.d. uniform; `{12,13} ↦ {23,12}`; pin lemma gives `(t, (h t (r i))_i)` law `iidMixtureLaw` | true | none |
| §0.3 red-pair | two triples sharing one pair | `7/8`; `1/2 + 1/2·(3/4)² = 25/32 ≠ 49/64`; Austin p. 115 same values | true | none |
| §1.1 graded/layered | `n = 0` | `GradedArray 0` one value; `Layered 0` value × sequence | true | none |
| §1.2 graded codings | top function of `v univ` | distinct top uniforms: i.i.d., independent of lower levels | true | none |
| §1.4 `Enriched`, `enrich` | `i ≤ j`, `c = ∅` | elaborated `KSet (↑↑j − ↑i)`, ℕ-subtraction, `i + (j − i) = j`; `c = ∅` gives `orig` | intended object | none |
| §2.1 local tail lemma | map `r m ↦ r (g m)`; red-pair | injective (range of `r` into itself, rest fixed); view over `r` ↦ view over `g.trans r`; pair red iff all `b ∪ {c}` edges, else each `3/4` | true | none |
| §2.2 locality | `n = 0`; swap `τ`; averaging over `π` | `a ∩ e₀ ⊊ e₀` since `|a| ≤ n`; recorded at grade `|a| + |c|`; `τ∘e.enum = e.enum∘π` gives another version | true | none |
| §2.3 relative independence | `e_j ≠ e₁`; copied bit `B` | `|e_j ∩ e₁| ≤ n`; two copies of `B` dependent without reservoir, trivial with it | true (Austin Prop. 3.12) | none |
| §2.4 rank reduction | constant bit, kernel `δ_{1−B}`; grade zero carrying `B` | sampled form: all `1−B` =ᵈ all `B`; joint law `(B,1−B) ≠ (B,B)`; with `B` at grade 0 sampled form fails | true; proved in Lean | none |
| §3.1 graded representation | `n = 0, 1`; `π` on positions | order of `b.map e.enum` is that of `b`; `π b` re-enumerated differs by `σ`, absorbed by lower symmetry; view ↦ `view.perm π` | true | N03 |
| `exists_setArray` (§3.2) | `k = 0` | one subset `∅`; `F v = c (v ∅)` codes any law of one value | true | none |
| §3.3 arity two | `i < j`, `i > j` | `jointArray F' (i,j) = F'(g,U_i,U_j,U_{s(i,j)})`; `i > j` by `F` symmetric under the swap `{0} ↔ {1}` | true | none |
| §4.1 `IsDissociated` | `k = 0`; coding without `U_∅` | `k = 0`: both readings return the value, independent of itself iff point mass; `k ≥ 1`: disjoint noise indices | true | none |
| `tfae_isDissociated` (§4.3) | `k = 0`; constant fair bit; diagonal coding `1{x = y, t < 1/2}` | trivial action: ergodic iff 0–1 law iff point mass iff extreme; `½δ₀ + ½δ₁`; off-diagonal 0 a.s., diagonal one shared bit | true | N01 |
| §5.1 encoding | `(1,1,2)`; `k = 0` | not injective → false; relational windows `k + l` restrict to disjoint blocks | true | none |
| `exists_hypergraphon_mixture`, `IsDissociated.exists_hypergraphon` (§5.2) | `k = 0`, `k = 1`, red-pair | `k = 0`: `W(t) = 1{t < p}` works, `hk` unused; `k = 1`: `U_m < W(U_∅)`, de Finetti; `W ∈ {0,1}`, `U_e < 1` a.s. | true | C01, C02 |
| `map_toSimpleGraph_sampleArray` (§5.3) | `v : ProperFace 2 → I` | `v = pairFace (v {0}) (v {1})`; edge iff `U_ab < G(U_a, U_b)`; pin sampler `u s(i,j) < edgeFactor`, strict | true | N01 |
| `graphonMixtureLawEquiv_symm_graphLaw` (§5.3) | symmetric `F`; `F' = if x<y then 1{c<½} else 1{c≥½}` | `graphOfArray`: `x(i,j) ∨ x(j,i)`, equal for symmetric `F`; asymmetric: set array `G(ℕ,½)`, `codingGraphon ≡ 1`, complete graph | true; symmetry needed | N01 |
| `map_comap_map_toSimpleGraph` (§5.3) | `τ` | `comap τ` adjacency `x {τ i, τ j}` = `toSimpleGraph (x ∘ relabel τ)` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | Exchangeability, Layer 8 | yes (Completed, on main) | yes: names exchangeable arrays and Aldous–Hoover | context only |
| §5.3, Downstream consumers | DenseGraphLimits (its Layer 9b) | yes (Completed, on main) | yes: "its graph case must induce the same infinite graph laws and the same quotient-valued graphon mixing measure" | context only |

- Source locators checked against the text: 12 in Austin 2008 (Theorems 2.9, 3.10, 3.14, 4.1; Definitions 3.7–3.9; Lemmas 3.11, 4.2; Propositions 3.12, 3.13; §3.6; printed page = page of the arXiv v3 file + 79, read from the running heads), 1 in Diaconis–Janson (Theorem 5.3).
- Library declarations opened at the pin: 34 Tau Ceti names of the contracts and of `Suggested.lean` (all found in the files named) and 11 Mathlib names.
- Cross-roadmap citations resolved: 2 (table above); no `*Needs:*` line cites a roadmap.
- Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder; the head merges with main without conflict.
- Elaboration: `Suggested.lean` elaborates with eleven `declaration uses sorry` warnings and nothing else. The elaborated types of the declarations of Layers 4 and 5 were compared with the README; no binder lost.
- One-tactic probes on the eleven admitted theorems (`rfl`, `simp`, `intros; rfl`, `exact?`): none closes.
- Downstream use: representation theorem, 4 clauses: `KSet`, `JointlyExchangeable` → §0.1; `subsetNoise`, `setArray`, `IsSymmetric` → §0.2; standard Borel → Mathlib; existence → §3.2, `exists_setArray`.
- Downstream use: hypergraphon mixture and single hypergraphon, 5 clauses: `ProperFace`, `IsSymmetricHypergraphon`, `sampleArray` → §5.2; exchangeability → §0.1; `IsDissociated` → §4.1; mixture → §§3.2, 4.2; all in Lean. Downstream use: graph compatibility (DenseGraphLimits), 5 clauses: `toSimpleGraph`, `graphLaw` → §5.3; `infiniteSampleLaw`, `Graphon`, `graphonMixtureLawEquiv`, `codingGraphon` → Tau Ceti at the pin; symmetric coding → §3.2; comparison → §3.3; in Lean.

Overlap check: read DenseGraphLimits, Exchangeability, RandomGraphs; nothing shared (graph laws and graphon mixtures: DenseGraphLimits; sequences and the two-dimensional array theorems: Exchangeability and Tau Ceti; arrays on `k`-sets and hypergraphons: this roadmap). No open roadmap and no Tau Ceti file at the pin mentions hypergraphons; SherringtonKirkpatrickModel uses only the two-dimensional theorem.

Source independence: 7 passages compared with 2 sources, none shared (longest run 3 words); largest share Austin 2008, 17 of 23 locators; contents compared with Austin 2008: independent (Layers 1–3 rest on its §3.3 in the order the `*Needs:*` lines of §§2.1–2.4 and 3.1 force; Layers 0, 4 and 5 have no counterpart section). Kallenberg 2005 could not be read.

Research link: The headline is the Hoover–Kallenberg representation in the form of Austin (2008, Theorems 2.9 and 3.14); §5.2 is the Elek–Szegedy limit object as Austin's Theorem 4.1; §5.3 meets Diaconis–Janson (2008, Theorem 5.3), which DenseGraphLimits asks for. Rests on the sources read.

Scope: mainstream mathematics — Austin, Probability Surveys 5 (2008), read from the article's running head; Kallenberg, Springer 2005, as listed in Austin's bibliography; Diaconis–Janson, Rendiconti di Matematica 28 (2008), not verified. Probability; no headline rests on the author's repository; built directly on Tau Ceti's two-dimensional theorems.

## Not verifiable

- Kallenberg 2005, Theorem 7.15 and §7.4, p. 318 (§0.2, §3.2), Theorem 7.22, Corollary 7.23 and §7.6 (scope): the monograph is behind the publisher's paywall and no legal copy is held; cited by locator only.
- Kallenberg 1992, Hoover 1979, Aldous 1981: listed in the References without a locator; not opened.

Automatic checks set aside as false positives: one fully qualified Tau Ceti theorem, which exists at the pin, was reported as a claimed declaration of this roadmap because the roadmap declares a predicate of the same short name.

## Source issues

- **Gap** in Austin 2008 at proof of Proposition 3.12, p. 107: the source says the tested cylinders involve colours of every rank on sets meeting the reservoir, and are measurable for its σ-algebra; it should be that the σ-algebra, defined on pp. 106–107 from top-rank colours only, is enlarged to every rank; affects the proof.

## For the human reviewers

- Licence: the README's References name the public repository `cameronfreer/graphon` as related formal work (its owner is the pull request's author); `Suggested.lean` was not compared with it.
- Not tested: Kallenberg 2005 (5 of 23 locators) could not be read; wording and locators were not checked against it.
