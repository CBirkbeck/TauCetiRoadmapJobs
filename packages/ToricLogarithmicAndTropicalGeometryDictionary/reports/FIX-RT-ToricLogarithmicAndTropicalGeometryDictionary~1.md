# FIX-RT-ToricLogarithmicAndTropicalGeometryDictionary~1

Repair of red-team round 1 (passes a and b) on the package of ToricLogarithmicAndTropicalGeometryDictionary. Three
findings, all P2: three applied. Of the small corrections and format notes, two are disputed in whole
or in part (sections below), and the rest are applied or not applicable (list at the end). Only
`packages/ToricLogarithmicAndTropicalGeometryDictionary/README.md` changed. `Suggested.lean`,
`additions.json`, the unit `additions/stacky-fans.md`, `sources.toml` and `design/plan.json` are
unchanged.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~1a/F01 (P2) — applied

**Changed.** 4.3: "exists and is unique for compact, positive and simple `(B, P)` (Chan–Leung–Ma,
Theorem 2.20, from GS I, Theorem 5.2)" → "for k algebraically closed and compact, positive and simple
`(B, P)` (… Theorem 2.20, over ℂ, from GS I, Theorem 5.2, over an algebraically closed field)".

**Evidence.** GS I works over an algebraically closed field in §3.3 (`gross-siebert-log-degeneration-data-i`
line 3640) and throughout §4, calling the hypothesis "vital in the proof of Theorem 5.2" (lines
4189–4191). Theorem 5.2 assumes it (line 5052) and its proof uses it (line 5177). Chan–Leung–Ma,
Theorem 2.20, is over ℂ.

**Same pattern elsewhere.**
- 4.1: the lifting condition stays a definition over any field. Its attribution now says that in
  GS I, Proposition 4.25, k is algebraically closed and, for positive `(B, P)`, the condition is
  equivalent to the existence of a normalized section.
- 4.4: the new construction of the log structure (1b/F01) is stated for k algebraically closed, and
  so is the pointer to it in 4.3.
- Scope list: "that a slab function exists and is unique, over an algebraically closed field, and
  that the slab functions determine a log structure …".
- 4.2 is unchanged: GS I, §2.2 and Proposition 2.32 are stated over a base scheme.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~1a/F02 (P2) — applied

**Changed.** 5.4: "the generalized cone complex given, as in ConeComplexesAndSubdivisions §6.1, by a
diagram …" → the same diagram of cones and face morphisms, which "need not be finite"; it is finite,
and `Σ(X)` a §6.1 complex, exactly when X has finitely many log strata. 5.5: Σ may be such a
diagram; a family uses only its cones and arrows. 5.4 has a new Check.

**Evidence.** The review's repair (b), not (a), because ACGS, Appendix C, the definition 5.4 cites,
imposes no finiteness condition "since we want to admit situations with infinitely many strata"
(`acgs-punctured-log-maps` lines 5459–5461). So (b) keeps the source's generality and the generality
the roadmap already stated.
- *Finiteness argument.* Each cone `Hom(M̄, ℝ_(≥0))`, M̄ sharp and fine, is strongly convex and
  full-dimensional. It therefore has finitely many faces, and finitely many face morphisms to any
  other cone.
- *Functoriality.* ACGS, Propositions C.4 and C.9.
- *Contract.* The ConeComplexesAndSubdivisions contract now records the difference.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/F01 (P2) — applied

**Changed.** 4.4 "the space of 4.2 with the log structure of 4.3" → a paragraph *The log structure of
the central fibre*, for k algebraically closed: domains `V(v)_m`, multiplicative `h_m`,
`f_vρ = h_(m₀)²/(h_(m₀−m₊)h_(m₀+m₊))`, the twisted inclusion `z^m ↦ h_m z^m`, and the pull-back of the
toric log structure. 4.3 "described through the local models of 4.4" → "constructed in 4.4".

**Evidence.** The finding holds: each section referred to the other, neither defined the log
structure, and "no twist" was undefined. The rule is taken from:
- Chan–Leung–Ma, §2.4, (2.11)–(2.13) (`chan-leung-ma-fukaya-conjecture` lines 826–852);
- the domains from GS I, Definition 4.23 (closure of `{z^p ≠ 0}`, lines 4703–4706);
- existence, uniqueness up to `Hom(Λ_v, O^×)`, gluing and log smoothness, cited to GS I,
  Theorems 3.22 and 3.27 and Definition 4.24 (lines 3690–3792, 4102–4116, 4714–4719).

**Checks and Needs.**
- In 4.4, the thickening Check now says that the log structure of `X₀†` is the pull-back along the
  twisted inclusion. A new Check sets `f = 1` (all `h_m = 1`) against `f = 1 + w` (where `h = 1` is
  impossible).
- In 4.3, the first Check now names `h_m = 1`.
- 4.4's Needs adds 4.1 and CrystallineCohomology §CR.5:log-algebra.3; 4.3's adds 3.4.
- The Needs lines have no cycle, since 4.3 only points forward in prose.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~1a/C01, RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/C03 (small correction) — applied differently

- **Applied:** the Dependencies paragraph of Layer 1 now cites `ConeComplexesAndSubdivisions §2.5`
  (and §§2.4 and 2.5 for 1.3). The section check accepts the id there.
- **Disputed:** the three Needs lines (1.1, 1.2, 1.3) keep "ConeComplexesAndSubdivisions Layer 2
  (its section on stacky fans)". I ran the section check on a scratch copy of the README with
  `ConeComplexesAndSubdivisions §2.5` on those three lines. It gave:

      UNRESOLVED: …/README.md:168: ConeComplexesAndSubdivisions §2.5: mentioned in the README, never defined
      UNRESOLVED: …/README.md:204: ConeComplexesAndSubdivisions §2.5: mentioned in the README, never defined
      UNRESOLVED: …/README.md:286: ConeComplexesAndSubdivisions §2.5: mentioned in the README, never defined
      sections: 3 finding(s) against 01466521c9ed

  The check reads the supplier on main, which does not yet contain the package's unit, and refuses a
  Needs citation of it. The layer form names the same unit: it is the only stacky-fan section of
  that layer, and the prose, Scope and contract all cite it as §2.5. The edge it gives is unchanged.
  It becomes `§2.5` once the unit is on main.

## RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/N02 (format note) — disputed

The note asks to list AnabelianGeometryAndNonabelianChabauty §3.2 (5.3) and LogCalabiYauPairs §2.2
(8.3) on Needs lines and under the supplier contracts. Neither is a prerequisite.
- The first is a special case of 5.3: its stable log curves over a standard log point are among
  the log curves 5.3 defines, so the relation runs the other way.
- The second is a remark that the weights of 8.3 are the analogue over R of its discrepancies.
  Nothing in 8.3 is computed from it.

A Needs paragraph holds prerequisites only, and the contracts list what is consumed. The other
"(a Check)" entries differ: a Check computes with the cited object. Both comparisons are already
named in `## Scope and ownership`, which is where the brief puts such statements. No change.

## Small corrections and format notes applied or not applied (no dispute)

- 1a/C02: applied.
  - WeightedBlowUps §7.1 is added to the Needs of 1.3 (a Check) and of 2.1 (a comparison), and to
    both Dependencies paragraphs.
  - ScatteringDiagrams §6.3 (a Check) is added to 4.3 and to the Layer 4 Dependencies.
  - For 3.2 I kept §9.1 and said what it supplies: a complex with finitely many cells, all bounded,
    each face the image of exactly one cell, is a lattice polytopal complex of §9.1, and the
    two-segment circle is §9.1's own non-example of the intersection property. Dropping §9.1 would
    have falsified the Scope and contract lines that list it.
- 1a/C03: applied. The citation is now "the paragraph before Corollary C, for toric varieties, and
  Corollary C, for smooth projective toric varieties" (`hanlon-hicks-lazarev-resolutions` lines
  123–134). "toric varieties and stacks" belongs to Corollary B (line 117).
- 1a/C04: applied. In the slab algebra w is a unit, the coordinate of the open orbit of `X_ρ`. On
  `V(v)`, w extends to the coordinate of `V_ρ(v) = Spec k[w]`, and the vertex point is `w = 0`.
- 1a/N01: not applicable in this package. A unit under `additions/` carries no References lines of
  the supplier, so its inline entry is the reader's only full reference. The move belongs to the
  port, as the note says.
- 1a/N02: applied (3.1: "there for a fan with convex support"; GS-F, the paragraph before
  Construction 1.17).
- 1b/C01: applied in 4.4. It defines `Z_ρ` (the zero locus of the component `f_ρ`) and
  `Z_(τ,i) = Z_ρ ∩ X_τ` for `ρ ∈ R_i`, with the source's statement that this does not depend on ρ
  (Chan–Leung–Ma, the paragraph before (2.16)). It also numbers the indices so that x lies in the
  first r of these sets, and only in those.
- 1b/C02: applied. 6.2 now says that the contact orders, which 6.3 defines from `f̄^♭`, and the
  puncture evaluation are invariants of the map and not further data.
- 1b/N01: applied. The base chart is named `σ : Q → A`, and model (iii) states `t = σ(ρ_q)`.
- 1b/N03: not applied. 4.4 and `exists_localModel_centralFibre` follow their sources (GS-F,
  Chan–Leung–Ma), which work over a field. Generalizing the Lean headline is a scope choice that no
  finding requires.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.3 existence and uniqueness | k = ℂ; k algebraically closed; k = ℝ | sources: CLM Thm 2.20 over ℂ; GS I Thm 5.2 over algebraically closed k, used in the proof (line 5177); nothing for ℝ | hypothesis added | 1a/F01 |
| 4.1 lifting condition | any k; k algebraically closed | the condition is defined for any k; the equivalence with a normalized section is GS I Prop 4.25, over algebraically closed k | definition kept, attribution qualified | 1a/F01 pattern |
| 4.4 relation (2.13) against GS I, Thm 3.22 | `g_(σ±)` built from the `h_m` | `g_(σ₊)(m₊) = h_(m₀+m₊)/h_(m₀)` and `g_(σ₋)(m₊) = h_(m₀)/h_(m₀−m₊)`; ratio `h_(m₀)²/(h_(m₀−m₊)h_(m₀+m₊)) = f^(⟨ď,m₊⟩)`, matching `g_(v−)/g_(v+) = d_ω ⊗ f_ω` | agrees | new text |
| 4.4, independence of `m₀` | `m₀ ↦ m₀ + a`, `a ∈ K_vρ ∩ Λ_v` | multiplicativity on `K_vρ`, `K_vσ₊`, `K_vσ₋` gives `(h_(m₀)h_a)²/(h_(m₀−m₊)h_a · h_(m₀+m₊)h_a)`, the same value | holds | none |
| 4.4, domains `V(v)_m` | the two rays of ℝ: `V(v) = Spec k[x,y]/(xy)`; `m = 1`, `m = 0` | `V(v)_1 = {y = 0}`, `V(v)_0 = V(v)` | as stated | none |
| 4.4, multiplicativity clause | `m = 1`, `m′ = −1` on the two rays | no common cone. Imposing `h_1 h_(−1) = h_0` on `V(v)` would need `h_1` on `{x = 0}`, where `z^1 = 0` | "whenever m and m′ lie in a common cone" needed | added |
| same, inclusion of domains | m, m′ in `K_vσ′`, `m + m′ ∈ K_vσ` | `m + m′` lies in the face `K_vσ ∩ K_vσ′` of `K_vσ′`, so m, m′ lie in it, hence `V(v)_(m+m′) ⊆ V(v)_m ∩ V(v)_(m′)` | consistent | none |
| 4.4 twist Check | `f = 1`; `f = 1 + w` | `h = 1` gives right side 1, which is the identity; for `1 + w`, `1 ≠ 1 + w` on any open subset of `Spec k[w]` (k infinite) | `h = 1` is excluded only in the second case | new Check |
| 4.4, Z model with `Z_(τ,i)` | focus-focus, `τ = ρ`, `p = r = 1`, `l = 1`, `φ̄ = max(0, m)`, `ψ₁ = max(0, −m)` | generators `X = (1,1,0)`, `Y = (−1,0,1)`, `q = (0,1,0)`, `u = (0,0,1)`, with `XY = qu`; `u ↦ f = 1 + w` gives `xy = t(1 + w)` | agrees with 4.3, Check 2 | 1b/C01 |
| 4.3, Check 2 | vertex chart, `w = z^m` | `f(0) = 1`; zero at `w = −1` | normalized, `Z = {w = −1}` | 1a/C04 |
| 5.4 finiteness | countably many `Spec k`; nodal cubic; `(𝔸², xy = 0)` | infinitely many zero cones; 3 strata, finite; 3 strata, finite | infinite case admitted, §6.1 when finite | 1a/F02 |
| 5.4, finitely many face morphisms | `σ_Z = Hom(M̄, ℝ_(≥0))`, M̄ sharp and fine | `u, −u ∈ σ_Z` forces `u = 0`, so the cone is strongly convex; it is full-dimensional, hence spanned by rays, so a lattice isomorphism onto a face is fixed by a permutation of primitive ray generators | finitely many | none |
| 3.2 / §9.1 | two-segment circle; unit cubes of `ℝⁿ`; boundary of a reflexive polytope | finite, bounded, each endpoint the image of one vertex cell: yes; infinitely many cells: excluded; finite and bounded: yes | as stated | 1a/C02 |
| 2.2 attribution | HHL lines 117, 123–134 | Cor B covers "toric varieties and stacks"; Cor C covers smooth projective | corrected | 1a/C03 |
| 3.1 attribution | GS-F lines 741–748 | `k[Σ]` there for `|Σ|` convex; the README's associativity argument does not use convexity | clause added | 1a/N02 |

## Checks

- `lake env lean packages/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean`, run from
  the content checkout: exit 0. The only output is `declaration uses 'sorry'` at lines 84 and 124
  (the two theorems).
- Signatures: `Suggested.lean` did not change, and no README statement of a Lean declaration
  changed (3.1, 3.4, and 4.4's first bullet, which keeps its hypotheses). I compared the recorded
  elaborated types against them again; nothing changed.
- Dependency check (final README):

      depcheck: 134 roadmaps, 644 edges, 0 problem(s)

  No UPWARD or CYCLE line. The reviews recorded 638 edges over 133 roadmaps. The citations added
  here (WeightedBlowUps §7.1, ScatteringDiagrams §6.3, CrystallineCohomology §CR.5:log-algebra.3,
  §2.5 in a Dependencies paragraph) go only to roadmaps on main that this roadmap already cited.
- Section check (final README):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
      sections: 0 finding(s) against 01466521c9ed (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Gate scans, run read-only with the worker's Python: `scan_process_residue` [],
  `scan_private_paths` [], `readme_identifiers_missing` [].
- `additions.package_problems`: [].

## Beyond the filed text

- 4.4: the construction of the log structure of `X₀†` (twisting functions `h_m`, their domains, the
  twisted inclusion, and the cited existence and gluing), and two Checks: the twist, and the
  thickening at Z.
- 5.4: the statement that the diagram may be infinite and is a §6.1 complex exactly when the log
  strata are finitely many, with a new Check. The Tropicalization section is not a filed section.
- 3.2: the comparison with lattice polytopal complexes of ConeComplexesAndSubdivisions §9.1.
- 4.3: Check 1 now verifies the multiplicative condition for `f = 1`.

## For the maintainer

- No name that another roadmap cites changed, and no section id was added, removed or renumbered.
- The new citations go to roadmaps on main that this roadmap already cited (WeightedBlowUps,
  ScatteringDiagrams, CrystallineCohomology, ConeComplexesAndSubdivisions). The supplier list is
  unchanged.
- At the port, the three Needs lines of 1.1–1.3 can take `ConeComplexesAndSubdivisions §2.5` once
  the unit is on main (1a/C01, 1b/C03). The unit's inline bibliographic entry can then move to the
  supplier's References (1a/N01).
- Ownership against open pull requests: no new object was introduced. The log structure of 4.4 is
  the existing slab-function item, made explicit.

## Doubts about the filed text

- The filed open gluing data and slab functions are over ℂ (`ℂ^×`-valued `PM(τ)`). The README states
  them over any field and now restricts to algebraically closed k only where GS I needs it. This
  covers the filed ℂ, so no departure.
- Chan–Leung–Ma, §2.4, define the domain of `h_m` as the locus where `z^m` is a unit, which cannot
  hold the relation (2.13) on `V_ρ(v)`, where `z^(m₀±m₊)` vanishes. The README uses GS I's domain,
  the closure of `{z^m ≠ 0}` (GS I, Proposition 3.14 and Definition 4.23), for which (2.13) is
  meaningful. This concerns a source, not the filed text.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Open gluing data | 4.1 | same statement. The attribution of the lifting condition now names its source's setting (GS I, Proposition 4.25, k algebraically closed); the definition stays over any field (1a/F01). |
| Slab function | 4.3, 4.4 | moved in part (1b/F01). The definition (normalized, multiplicative condition) stays in 4.3. "It determines a log structure on X₀ ∖ Z … log smooth over the standard log point" is constructed and stated in 4.4, with a polarization, and 4.3 points to it. Existence and uniqueness are cited for k algebraically closed (1a/F01), which contains the filed ℂ. Check 1 is the same, with the twist made explicit; Check 2 is reworded (1a/C04); Check 3 is the same. |
| Local model of a toric degeneration | 4.4 | corrected: RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/F01. Filed Check 3: "The 0-th order thickening is the chart V(v) (resp. its analogue at τ) of X₀ with its log structure." Now: the 0-th order thickening is `V(v)` with the restricted toric log structure, the log structure of `X₀†` is its pull-back along the twisted inclusion (equal when all `h_m = 1`), and at Z a neighbourhood maps to `Spec k[P_(τ,x)]/(q)` (Chan–Leung–Ma, (2.14), (2.18)–(2.19)). The rest is reworded: "the local model of the chart V(v)", `Z_(τ,i)` defined (1b/C01). |
| Tropical map | 5.5 | corrected: C01 (FIX-DESIGN~3), carried. Reworded (1a/F02): Σ is a generalized cone complex whose diagram need not be finite. |
| Punctured map | 6.2 | reworded (1b/C02): contact orders and puncture evaluation are invariants of the map. |
| Virtual resolution | 2.2 | same statement; the Hanlon–Hicks–Lazarev attribution is corrected (1a/C03). |
| Monoid ring of a fan | 3.1 | same; source clause added (1a/N02). |
| Integral tropical manifold | 3.2 | corrected: F01 (FIX-PKG~3), carried; the §9.1 comparison is added (1a/C02). |
| Toric stack | 1.1 | corrected: F01 (FIX-PKG~2), carried; only the Dependencies paragraph changed (§2.5, 1a/C01). |
| Toric Deligne–Mumford stack | 1.3 | carried as the earlier reports have it; only its Needs and Dependencies changed (WeightedBlowUps §7.1 for a Check, 1a/C02; §2.5 in Dependencies, 1a/C01). |
