### C0.8 Resolution of complex analytic germs

Let `V` be a reduced complex analytic space of §C-1.1 whose underlying space is Hausdorff and second
countable, with the singular locus `Sing V`, the regular locus `V ∖ Sing V` and the global irreducible
components of §C0.6. A *resolution* of `V` is a proper holomorphic map `π : Ṽ → V` from a complex
manifold `Ṽ` that restricts to a biholomorphism from `Ṽ ∖ π⁻¹(Sing V)` onto `V ∖ Sing V` and induces a
bijection from the irreducible components of `Ṽ`, which are its connected components, onto those of `V`
(Popescu-Pampu, *Complex singularities and contact topology*, Winter Braids Lect. Notes 3 (2016),
Exp. III, Definition 2.32). For a closed complex submanifold `C` of `V` that contains no irreducible
component of `V`, the *blow-up* of `V` along `C` is, over an open set where `V` is a closed analytic
subset of an open `Ω ⊆ ℂᴺ` in which `C` is a closed submanifold, the closure of the preimage of `V ∖ C`
in the blow-up of `Ω` along `C`: the strict transform of `V` (Popescu-Pampu, Definitions 2.38 and
2.41). Prove that these local models do not depend on the embedding and glue to a reduced complex space
with a proper holomorphic map to `V`, biholomorphic over `V ∖ C`.

Prove: every germ `(V, x)` of a reduced complex analytic space has a representative, an open
neighbourhood `V` of `x`, with a resolution `π : Ṽ → V` that is the composite of finitely many blow-ups
along closed complex submanifolds, each lying over the singular locus of `V` (Hironaka; Popescu-Pampu,
Theorem 2.40 and the paragraph after it, which records that Hironaka's proof applies to complex
analytic germs).

*Route.* The analytic local ring `O_{V,x}` is a reduced Noetherian local `ℚ`-algebra, a quotient of a
convergent power series ring, whose completion is the corresponding quotient of the formal power
series ring (§C-1.2). Prove that it is quasi-excellent: its formal fibres are regular by the Jacobian
criterion in characteristic zero, the derivations `∂/∂zᵢ` of the convergent power series ring
extending to its completion. ResolutionOfSingularitiesCharacteristicZero §7.5 then resolves
`Spec O_{V,x}` by a finite sequence of blow-ups in regular centres over the singular locus. Each
scheme of the sequence is the projective spectrum over `O_{V,x}` of a finitely generated graded
algebra, so each centre is cut out by finitely many homogeneous equations whose coefficients are
germs at `x`; over a small representative these define a closed analytic subspace of the
corresponding analytic blow-up, by a coherent ideal (§C0.2). At a point over `x` the analytic local
ring of the analytic blow-up and the local ring of the scheme-theoretic blow-up at the corresponding
closed point have the same completion, so regularity passes from the algebraic centres and the
algebraic source to their analytic counterparts near the fibre over `x`. That fibre is compact, so
after shrinking the representative every centre is a closed submanifold and the last space is a
complex manifold. The composite is biholomorphic over the regular locus because every centre lies
over the singular locus, and bijective on irreducible components because the regular locus is dense
in each component (§C0.6).

*Needs:* §C-1.1 (`ComplexAnalyticSpace`, reduced spaces and local models); §C-1.2 (completed stalks);
§C0.2 (coherent analytic ideals and closed subspaces); §C0.6 (`analyticSetGeometry`: singular and
regular loci, global irreducible components); ComplexKahlerGeometry §1.2 (holomorphic submanifolds);
ResolutionOfSingularitiesCharacteristicZero §7.5 (strong resolution of quasi-excellent schemes).

**Checks.**

- A complex manifold is resolved by its identity map, with no blow-up.
- The cusp `y² = x³` is resolved by one blow-up of the origin: in the chart `y = vx` of the blow-up of
  `ℂ²` its strict transform is the smooth curve `v² = x`, and the composite with the blow-down is the
  normalization `t ↦ (t², t³)`.
- The node `xy = 0` is resolved by one blow-up of the origin, whose strict transform is two disjoint
  lines: the resolution has two connected components, as the node has two irreducible components; the
  normalization of one branch alone is proper and biholomorphic over the regular locus of that branch
  but misses the other component.
- The blow-up of a point of `ℂ²` is proper and an isomorphism off the point, but it is not a
  resolution of `ℂ²`: a resolution is biholomorphic over the whole regular locus, so its centres lie
  over the singular locus.
