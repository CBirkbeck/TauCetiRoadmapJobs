# Repair report: FIX-DESIGN-TriangulatedGenerationAndDecompositionsDictionary~3

Files changed: `packages/TriangulatedGenerationAndDecompositionsDictionary/design/README.md`,
`design/plan.json`, `sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was
elaborated and no `#check` comparison applies. The review has one finding (F01), one small
correction (C01) and one format note (N01). All three are applied, and each has a section below.

## F01 (P2) — applied

2.3, second Check: "the data are C = ⟨ker r_U, l(C_U)⟩" → s₂ first gives ⟨ker r_U, l(C_U)⟩,
which always exists; s₁ first gives ⟨l(C_U), ^⊥l(C_U)⟩, which exists exactly when l(C_U) is left
admissible (the Fargues–Scholze form). A quiver negative control was added, and the plan test
`open_closed` matches.

Verification. The review's instance is right, and I recomputed it in D(A) (the stable ∞-category of
EnhancedDerivedSheaves §E1.3) rather than D^b(mod A), so that C is a stable ∞-category as 2.3
requires:

- r_U = RHom(P₂, −) sends M to M₂ and has the fully faithful left adjoint − ⊗_k P₂.
- The decomposition ⟨{N ⊗ P₂}, {N ⊗ P₁}⟩, with s₁ first, satisfies the definition:
  Hom(N ⊗ P₁, Σᵐ N′ ⊗ P₂) = Hom(N, Σᵐ (N′ ⊗ P₂)₁) = 0. The counit M₁ ⊗ P₁ → M is an isomorphism at
  vertex 1, so its cone has acyclic vertex-1 part and is (cone)₂ ⊗ P₂. Convergence holds by 2.3(ii).
- S₁ = (k → 0) has r_U(S₁) = 0, but it is not of the form N ⊗ P₁, since that would need N ≅ 0 at
  vertex 2 and hence S₁ = 0.

The source matches the review's reading. In FarguesScholze2021, the proof of Prop VII.7.3 (lines
10594–10601) names the subcategories j_♮D_lis(V) and the image of π_(b♮)q_b^*, the left adjoint of
i^(b*) (Prop VII.7.2, lines 10563–10567). Base change for ♮ (Prop VII.3.1(iii), lines 9980–9990)
applied to the empty fibre product V ×_U Bun_G^b gives i^(b*)j_♮ = 0. So that image has no morphisms
to j_♮D_lis(V), and in the order of the Conventions the decomposition is ⟨j_♮D_lis(V), image⟩.
FS's V and U play the roles of U and X in the Check.

The review's suggested wording was used, with one addition: the reason why ⟨ker r_U, l(C_U)⟩
always exists. The inclusion of l(C_U) has the right adjoint l r_U, and l(C_U)^⊥ = ker r_U, so
2.2(ii) applies.

Pattern. I searched for ⟨ker r_U, l(…)⟩ elsewhere:

- The Layer 2 Example "Open and closed pieces" asserts only that this decomposition exists, which
  is true. As the review says, it was left unchanged.
- The 2.3 paragraph on Fargues–Scholze (l_(ij) = j_♮) is correct and unchanged.
- No other place states two-strata data.

The FS locators Prop VII.3.1(iii) and Prop VII.7.2 were added to References, the plan's locator
for 2.3 and `sources.toml`.

On the review's question to the author: the order of the strata stays free, as "in some order"
says. Both forms occur. The recollement form ⟨ker r_U, l(C_U)⟩ is always available, and FS uses the
other. Fixing one order would exclude one of them. The Check now says which data each order gives.

## C01 (small correction) — applied

Scope bullet on TiltingTheory: "leaves tilting objects … to TiltingTheory … and does not state
them" → "6.1 recalls the definition … only to state 6.1(ii), and develops no theory of tilting
objects: such a theory is outside this roadmap and belongs with TiltingTheory." The rest of the
bullet is unchanged.

Checked against TiltingTheory on main. Its scope paragraph leaves general tilting-object theory
and silting out, so "silting, which TiltingTheory's scope leaves out" stays true. The open revision
of TiltingTheory says the same of silting. 6.1's own sentence ("This roadmap does not own tilting
objects") is consistent with the new bullet and was left as it is.

## N01 (format note) — applied

4.1: "Prove:" → "Prove, with the octahedral axiom for (i):". Only (i) needs it, through 2.1(v). (ii)
is thick⟨a ⊗ O⟩ = A and needs no extensions.

Pattern. Two other places use a result that needs the octahedral axiom without saying so:

- 1.1(iv): thick⟨𝒢⟩ is the union of the ⟨𝒢⟩_A^[−A,A]. The union is closed under extensions only by
  1.1(iii). Changed to "With the octahedral axiom, for nonempty 𝒢, …".
- 1.2(i): "finite exactly when E ∈ thick⟨𝒢⟩" needs thick⟨𝒢⟩ to equal the union of the levels.
  Mathlib's `ObjectProperty.triangEnvelope` is triangulated only under `[IsTriangulated C]`
  (`Mathlib/CategoryTheory/Triangulated/Generators.lean`, the instance at line 178). Changed to "For
  nonempty 𝒢, and with the octahedral axiom, …".

The plan's 4.1 hypotheses gained "the octahedral axiom for the K₀ criterion". The plan's 1.1 and
1.2 hypotheses already named the axiom.

No other "Prove:" section was affected:

- 2.3, 5.1, 6.1, 7.2, 7.3 and 9.1 compose no extensions.
- In 6.1(ii), fullness gives T = tri⟨E_i⟩ ⊆ thick⟨⊕E_i⟩ directly.
- 7.1(i) uses only closure under extensions and Σ.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.3 Check, s₂ first: data = ⟨ker r_U, l(C_U)⟩, always exists | C_U = 0; r_U = id; general l | l(C_U) = 0: ⟨C, 0⟩, ker r_U = C. r_U = id: ⟨0, C⟩, ker r_U = 0. In general Hom(Σᵐ l c, Y) = Hom(Σᵐ c, r_U Y), and c = r_U Y gives l(C_U)^⊥ = ker r_U; the inclusion's right adjoint is l r_U | holds | new text |
| 2.3 Check, s₁ first: data = ⟨l(C_U), ^⊥l(C_U)⟩, exists iff l(C_U) left admissible | quiver 1 → 2 in D(A); D(k × k) with l the first factor | quiver: ^⊥{N ⊗ P₂} = {N ⊗ P₁}, left adjoint M ↦ cone(M₁ ⊗ P₁ → M). D(k × k): both orthogonals are D(0 × k), so the two orders give the same data | holds | new text |
| 2.3 Check, the FS form | FarguesScholze2021 Props VII.7.2, VII.7.3, VII.3.1(iii) | Hom(L a, j_♮M) = Hom(a, i^(b*)j_♮M) = 0, since V ×_U Bun_G^b = ∅ | image after j_♮D_lis(V) | locators added |
| 2.3 negative control | S₁, P₁, P₂ in D(A) | r_U(S₁) = (S₁)₂ = 0; N ⊗ P₁ has vertex spaces (N, N), so S₁ = (k, 0) is not of that form; Hom(P₁, P₂) = (P₂)₁ = 0 | not ⟨ker r_U, l(C_U)⟩ | new Check |
| 2.3(i), free order | orders σ_i on S_i that disagree with σ_j restricted to S_i | a pair s, t ordered both ways has Hom = 0 in both directions (orthogonal), with no contradiction; C_s is still identified along the l_(ij) | holds | none |
| 4.1(i) with the axiom | K₀ via 2.1(v); A = tri⟨E⟩ in D^b of the quiver | K₀(T) = ℤ² = K₀(A) ⊕ K₀(^⊥A) = ℤ ⊕ ℤ, so A is not a phantom; (ii) at Y = Spec k: a ⊗ O = a | holds | N01 |
| 1.1(iv) with the axiom | X ∈ ⟨𝒢⟩_a^[−a,a], Y ∈ ⟨𝒢⟩_b^[−b,b] | an extension lies in ⟨𝒢⟩_(a+b)^[−c,c] ⊆ ⟨𝒢⟩_d^[−d,d] with c = max(a, b) and d = a + b, by (iii) and then (ii); Σ moves a level to index a + 1 | holds | N01 pattern |
| 1.2(i) with the axiom | 𝒢 = {k} in D^b(mod k[ε]); 𝒢 = ∅ | k[ε] has time 1 and lies in thick⟨k⟩; for empty 𝒢 the claim would also hold (thick⟨∅⟩ = {0}, which is every level of ∅), so excluding it costs nothing | holds | N01 pattern |
| C01 bullet | TiltingTheory on main and its open revision | main leaves general tilting-object theory and silting out; the revision owns tilting objects and leaves silting out; 6.1 states only the definition and (ii) | true in either state | C01 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 (negative-control Check) | EnhancedDerivedSheaves §E1.3 | yes (main) | yes | the enhanced derived category of a ring or ringed site, any ring (its own Checks use D(𝔽_p[G])); already in Layer 2's Dependencies |
| 2.3 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E5:presentability.2 | yes (main) | yes | unchanged; the resolver finds them |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes (main) | yes | unchanged |
| Scope (C01) | TiltingTheory §T2.1 | yes (main) | yes | classical tilting modules; scope paragraph read |

`roadmaps resolve` on the edited README reports no cross-roadmap citation and no Lean name found
nowhere (main a6f6af3, 341 open heads).

## Dependency check

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

The output has no UPWARD or CYCLE line. The review recorded 38 roadmaps and 147 edges. A gate run
on a scratch copy of the README before this round gives the same 37 and 146, so the change comes
from the merge order and main, not from these edits. No supplier addition and no gap: the plan's
`gaps` list is empty and `additions.json` is not used.

## For the maintainer

- No name that other roadmaps cite changed. No layer, section or id was renumbered.
- The review's "For the human reviewers" item (which roadmap owns tilting objects of a triangulated
  category) was not acted on, as the brief directs. The reworded Scope bullet is true whichever
  state of TiltingTheory is merged.
- Ownership against open pull requests: the closest open roadmaps were checked by object in round
  2. This round adds no construction, so it needed no new ownership search beyond reading
  TiltingTheory's open revision for C01.
- Sources: FarguesScholze2021 was read in the cache, at Prop VII.3.1, Prop VII.7.2, and Prop VII.7.3
  with its proof. No new source and no `needs-references.toml` request.
