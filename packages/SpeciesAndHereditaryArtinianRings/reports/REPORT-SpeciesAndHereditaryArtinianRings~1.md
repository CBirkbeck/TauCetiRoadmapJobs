Triage (claude) of REPORT-SpeciesAndHereditaryArtinianRings~1 at 2ac6a06
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/README.md`
is unchanged between the commit the reporter read (`eb3a946f19d9`) and main (`2ac6a06`).
§5.3 attaches dimension sequences to the edges of "a finite oriented graph", reflects at sinks, and
defines the branch system as the nonnegative vectors that admissible reflections take to a simple
coordinate vector. §5.4 then asserts, with no further hypothesis, that this branch system is finite
exactly when the underlying Coxeter diagram is a disjoint union of finite Coxeter diagrams. Nothing in
Layer 5 restricts the orientation: the Conventions say "Basic definitions allow cycles; the
tensor-ring/artinian bridge uses acyclic species", and the only places where cycles are excluded are
Layer 2 (the tensor ring), §4.3 and Layer 6 (§6.2 rules cycles out at the level of the ring).
`Suggested.lean` pins no statement of §5.4 (it has only `IsDimensionSequence` and `branchTail`), so the
README text is the whole statement.

**Counterexample, checked by hand.** Take three vertices with arrows 1 → 2 → 3 → 1, each edge carrying
the sequence (1,1,1). No vertex is a sink, so the only admissible reflection sequence is the empty one,
and the branch system of §5.3 is exactly the three simple coordinate vectors: it is finite. The
underlying Coxeter diagram is a triangle with all exponents 3 (type Ã₂), which is connected and is
not a finite Coxeter diagram; equivalently the form x₁² + x₂² + x₃² − x₁x₂ − x₂x₃ − x₃x₁ vanishes at
(1,1,1). So the implication "finite branch system ⟹ finite Coxeter diagram" of §5.4 fails as written.
The same happens for any orientation in which admissible sequences run out: a pair of opposite arrows
between two vertices (no sink at all), or a directed triangle with one extra arrow to a new sink (one
reflection is possible, after which there is no sink). The failure is therefore exactly the presence of
an oriented cycle; on a finite acyclic orientation every vertex can be reflected in a full sink
ordering and sequences never run out.

The other implication and the count are not affected: a disjoint union of finite Coxeter diagrams is a
forest, so every orientation of it is acyclic.

**The source.** I read [DRS, §3, pp. 236–237] (text extracted from the full text linked in the
README's references). The source defines the orientation from the map d, reflections at sinks,
(+)-admissible sequences, preprojective vectors and Theorem 1 with no acyclicity hypothesis in that
section, so the roadmap's wording reproduces an omission of the source faithfully; the directed
triangle is equally a counterexample to the literal wording there. The source uses the branch system
in [DRS, §4, Theorem 2, p. 238] only for the pair (Γ,d) of a hereditary artinian ring, whose species
has no oriented cycle (this is my reading of the use; the source does not state acyclicity). The
citation in §5.4 is accurate; the statement needs the hypothesis made explicit.

**What I take from the reporter (data).** The linked Tau Ceti pull request #75061 (merged as
`a478ea2`) is newer than the pin; I read its files at that commit.
`TauCeti.DimensionSequence.LabeledGraph.branchSystem` (in
`TauCeti/RepresentationTheory/Species/LabeledGraph.lean`) is the set of `x ≥ 0` for which some
sink-admissible list reflects `x` to a simple coordinate vector, which matches §5.3. The theorem
`TauCeti.DimensionSequence.LabeledGraph.IsSimplyLacedLabeling.finite_branchSystem_iff_titsForm_posDef`
(in `TauCeti/RepresentationTheory/Species/SimplyLaced/Finite.lean`) states
`G.branchSystem.Finite ↔ (titsForm V).PosDef` under `G.IsSimplyLacedLabeling q` and
`Quiver.IsAcyclic V`. It is the simply laced case of §5.4 with the acyclicity hypothesis added; it does
not cover general labels, which the pull request itself says remain open. The verdict rests on the
hand-worked counterexample above, not on this declaration.

No suspicious instructions were found in the issue, the pull request or the fetched source.

## Correction

Layer 5 of `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/README.md`:

- **§5.4 Finite branch systems** (restated, not removed). The criterion should be stated for a finite
  labelled graph whose orientation has **no oriented cycles** (in particular no pair of opposite
  arrows): for such a graph the branch system of §5.3 is finite exactly when the underlying Coxeter
  diagram is a disjoint union of finite Coxeter diagrams, and for a connected diagram of rank n and
  Coxeter number h its cardinality is nh/2. The count needs no extra hypothesis, since a finite
  Coxeter diagram is a forest. The citation [DRS, Theorem 1, p. 237] stays; the roadmap should say in
  its own words that acyclicity is a hypothesis it adds because the definition by sink reflections
  only sees the diagram when admissible sequences can be continued through every vertex.
- **§5.3 Reflections of labelled graphs** (optional clarification, same layer). The definition may
  keep arbitrary finite oriented graphs, in line with the convention that basic definitions allow
  cycles; it would help to record that with an oriented cycle admissible sequences can terminate, so
  the branch system can be finite for a non-finite diagram.
- **Checks of Layer 5.** Add the directed triangle with labels (1,1,1): no sink, three branch vectors,
  diagram Ã₂. A criterion stated without acyclicity must fail this check.

No change is needed in Layer 6: §6.2 already rules out cycles for hereditary rings of finite type
before §5.4 is applied, and §§6.3–6.5 use §5.4 only for finite Coxeter diagrams, which are forests.
`Suggested.lean` needs no change, since it states nothing from §5.4.
