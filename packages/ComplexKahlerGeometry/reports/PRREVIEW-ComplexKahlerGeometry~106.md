# Review of ComplexKahlerGeometry (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `f141f54`. I checked the new §5.11, the edited *Needs:* lines of 5.1, 5.4, 5.7 and 5.8, the opening of 5.1 and the Layer 5 dependencies against what each section uses and against PseudodifferentialOperators P1.0 on main. The cycle 5.1 → P1.0 → 5.1 is gone, no section, id or Lean declaration is removed, and `Suggested.lean` is unchanged and elaborates. Accepted with no findings. There are three small corrections (one in untouched text) and three format notes, none blocking. Two licence questions on untouched references are left for the humans.

## Previous findings

- The previous review of this folder raised no finding, small correction or format note, so there is nothing to account for.

## C01 — §5.11 constructs the action but states none of the properties its consumers use

An implementer of 5.4, or of ComplexComparisonPartII's Check on currents, needs two facts about the action that no target states. The first is that on the distribution of a smooth section the action is the distribution of P applied to that section. 5.4 uses this when it proves "agreement on smooth sections and distributions" (line 1589), and its *Needs:* line now cites 5.11 for exactly that agreement (line 1667). The second is that in a chart with the trivial line and density `dx`, the action of `∂_j` is Mathlib's `Distribution.lineDerivCLM` (`Mathlib/Analysis/Distribution/Distribution.lean`, `lineDerivCLM_apply`: `T' f = −T(f')`). ComplexComparisonPartII's Check (its README, line 2981) takes this as "transported from K5a's operator action". Both facts follow at once: the first from P1.0's integration by parts on compact supports, the second from the transpose of `∂_j` being `−∂_j`. The text moved unchanged from 5.1, so this gap is older than the change, but §5.11 now sits on its own with no API at all.

The smallest repair is two API bullets under §5.11. (i) For a smooth section s of E, P applied to the distribution of s is the distribution of Ps, by P1.0's integration by parts. (ii) Under 5.1's chart comparison, the action of `∂_j` on the trivial line with density `dx` is `Distribution.lineDerivCLM` along `e_j`.

## C02 — Hyperfunctions still cites §5.1 for the action that is now §5.11

Hyperfunctions §4.1 proves that ι is compatible with differential operators (`d(ιu) = ι(du)`). Its *Needs:* line (its README, line 1155) and its Layer 4 dependencies (line 1283) cite "ComplexKahlerGeometry §5.1; PseudodifferentialOperators §P1.0". The action of differential operators on distributions is now §5.11. A reader who follows the citation still finds the new pointer sentence in 5.1 ("The distributional operator action on its carriers is 5.11's", line 1246), so nothing breaks. If citations should follow the material they use, as the description does in eighteen other READMEs, Hyperfunctions §4.1 and its Layer 4 dependencies would read "§§5.1, 5.11". This creates no cycle, since 5.11 needs only 5.1 and P1.0.

## C03 — Untouched text: README, §5.1 *Needs:* line, omits the connection layer the section uses

§5.1 proves that its test seminorms are independent "of atlas and auxiliary connection" (line 1315), and Layer 5's dependencies say that 5.1's carriers use SmoothBundlesConnections B3–B4 (line 2150). §5.1's *Needs:* line (line 1337) lists only SmoothBundlesConnections B2.2–B2.4. Adding B3 (its induced connections, B3.3) to that line would make the two agree. This is for a separate change: the pull request did not write either line.

## N01 — Suggested Check for §5.11: bilinear transpose against Hermitian formal adjoint

P1.0 supplies both a bilinear density transpose and a metric formal adjoint, and using the latter is the plausible wrong reading. Take ℝ with the trivial complex line, density `dx`, `P = ix·d/dx` and `f = x`. The transpose gives `P(T_f) = T_(ix)`, while composing with `P* = ix·d/dx + i` gives `T_(−ix)`. Also, `(d/dx)δ₀` pairs `φ|dx|` to `−φ′(0)`.

## N02 — The negation ending §5.1's *Needs:* line could become prose

"No differential-operator core is an input." (line 1340) names nothing a tool can read, and the opening paragraph of 5.1 already says it. Elsewhere the description moves such negations out of *Needs:* paragraphs.

## N03 — The Layer 5 bullet of Scope and ownership has no entry for 5.11

It names a topic for each of 5.1–5.10 (lines 3430–3436) but not the action of differential operators on bundle distributions. Adding that phrase would keep the list complete.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 5.11: `Pu = u∘Pᵗ`, the bilinear transpose on density-valued tests | ℝ, trivial line, `dx`; `P = d/dx`; `u = δ₀`, `u = T_(x²)` | `Pδ₀(φ) = −φ′(0)`; `P T_(x²) = T_(2x)`; agrees with `lineDerivCLM_apply` (`−T(f′)`) | true | C01 (no API stated) |
| 5.11: transpose, not formal adjoint | `P = ix·d/dx`, `f = x` | transpose: `T_(ix)` = `T_(Pf)`; with `P* = ix·d/dx + i`: `T_(−ix)`, wrong sign | text says transpose: right | N01 |
| 5.11: degenerate cases | rank 0 or empty M; order 0, `P = 3·Id` | test and distribution spaces 0, action 0; order 0: fibrewise transpose, action is multiplication by 3 | true | none |
| 5.1 *Needs:* "No differential-operator core is an input" | every construction in 5.1's body | orientation line, density bundle, BundleTest, LF topology, BundleDistribution, chart comparison, tempered extension, finite order: none uses P1.0 | true | N02; C03 (B3 missing, untouched) |
| The cycle is broken | P1.0 on main, its README lines 345–350, 368, 2169–2171 | P1.0 needs only 5.1's density bundle, "independently of K5a's distribution or Sobolev topologies"; 5.11 → P1.0 → 5.1, and 5.1 no longer needs P1.0 | acyclic | none |
| 5.4 *Needs:* adds 5.11 | 5.4 line 1589 | uses distributional `P` to prove agreement of the Sobolev extension on distributions | citation accurate | C01 |
| 5.7 *Needs:* adds 5.11 (sampled target 5.7) | 5.7 line 1818; Demailly Ch. VI (3.16)–(3.17), p. 295 | `Pu` for `u ∈ L²` is distributional; Demailly: Hodge decomposition and isomorphism for a flat Hermitian bundle, p. 295, as cited | accurate | none |
| 5.8 *Needs:* adds 5.11 (sampled target 5.8) | 5.8 lines 1961–1962 | "smooth and distributional action commutes with restriction" uses 5.11 | accurate | none |
| Layer 5 dependencies sentence | the *Needs:* lines of 5.1, 5.4, 5.7, 5.8, 5.11 | order 5.1 → P1.0 → 5.11 → 5.4, 5.7 → 5.8 → 5.10 matches every *Needs:* line | consistent | none |
| 5.1 opening: action "is 5.11's" | 5.11 heading, line 2127 | 5.11 exists in Layer 5 with that subject | true | none |
| 5.4 locator Demailly Ch. VI (2.1)–(2.2), p. 289 | demailly-agbook line 14239–14242 | Sobolev lemma `k > l + m/2`, integer Rellich on a compact manifold, printed p. 289 | verified | none |
| Headline `hodge_theorem_deRham` (5.7) | `Suggested.lean`, unchanged | elaborates; statement unchanged by the edit to 5.7's *Needs:* line | unchanged | none |
| Headlines `newlander_nirenberg`, `dolbeault_grothendieck_polydisc`, `finrank_dolbeaultCohomology_serre`, `finrank_deRhamCohomology_eq_sum_dolbeault`, `hard_lefschetz` | `Suggested.lean` against merge base | identical file; 27 `sorry` warnings, nothing else | unchanged | none |
| Record: layers and ids | merge-base README against head | 8 layers, 0 removed or retitled; 5.1 keeps its title and subject; 5.11 is a new id | kept | none |
| Description: CKG gains §5.11 "stood on PseudodifferentialOperators P1.0"; no statement added or dropped | the diff | 5.11's text is 5.1's removed sentence verbatim, with "5.1's" added; Needs lines follow | agrees | none |

- Source locators checked against the text: 2 (Demailly Ch. VI (2.1)–(2.2), p. 289; (3.16)–(3.17), p. 295). The changed text has no locators. The other sampled targets (1.1, 1.3, 1.4, 2.1, 2.5, 3.2, 4.4, 4.5, 5.3, 5.5, 6.4, 7.2, 7.8) are outside the changed passages.
- Library declarations opened at the Mathlib pin: `Distribution.lineDerivCLM` and `lineDerivCLM_apply` (`Mathlib/Analysis/Distribution/Distribution.lean`); `TestFunction.lineDerivCLM` (`Mathlib/Analysis/Distribution/TestFunction.lean`); `TemperedDistribution.instLineDeriv`.
- Cross-roadmap citations resolved on main: PseudodifferentialOperators P1.0 (README lines 107–448, contract lines 2165–2172); Hyperfunctions §4.1 and Layer 4 dependencies; GeometricCurrents' use of §5.1 (its table row says "no later PDO … is an input", consistent with the new 5.1); ComplexComparisonPartII line 2981; SchrodingerOperatorsAndSpectralTypes line 2049 (generic "K5a's distributional action", still accurate).
- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean`: 27 `sorry` warnings and nothing else. The file is identical to the merge base. The four definitions that appear to drop section binders (`dolbeaultCocycles`, `dolbeaultCoboundaries`, `DolbeaultCohomology`, `lefschetzMap`) need none of them in their bodies. The theorems about them carry those binders.
- Automatic checks: all passed on this head. Files changed outside this folder are all roadmap folders that the pull request itself changes.
- Other open pull request changing this README: one (RiemannHypothesisForDirichletLFunctions and others) adds §3.5a in Layer 3 and does not touch Layer 5. The two heads merge cleanly in this file.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections and Hyperfunctions (closest lists), plus GeometricCurrents and PseudodifferentialOperators for the moved object. The action of differential operators on manifold bundle distributions is owned by this roadmap (§5.11). P1.0 owns the operators and the transpose and says "K5a extends these fixed operators to its distributions". Hyperfunctions, GeometricCurrents and ComplexComparisonPartII consume it. Nothing has two owners.

Source independence: changed passages only. 3 passages compared (5.11's construction, 5.1's new opening sentence, 5.4's new *Needs:* clause) with 1 source (demailly-agbook Ch. VI §§1–2, its formal adjoint (1.6) and distributional extension in (2.3)), none shared. Largest share is demailly-agbook, 43 of 58 locators, as the earlier review counted; the change adds no locator. No layer is added, removed or reordered, so the earlier contents comparison (independent) stands.

Research link: Layer 8's Iwasawa-manifold and nilmanifold comparisons are the starting point of Angella (2012) on the cohomologies of the Iwasawa manifold and its small deformations. 7.8's unitary-character lines are the elliptic input of Berwick-Evans and Tripathy (2021). This rests on the README's References.

## Not verifiable

- `webster-nn`, `koszul-malgrange`, `griffiths-harris`, `hormander-alpdo1`, `raghunathan-discrete-subgroups`, `nomizu-nilmanifolds`, `wells-dacm`: recorded as uncertified and cited by locator only. None is cited in a changed passage.

Automatic checks set aside as false positives: the scan of cited Lean names reports `TauCeti.Analysis.Distribution.DeltaSeries` and `TauCeti.Geometry.Symplectic.Manifold.AlmostComplex.Eigenbundle` as found nowhere. Both are module paths whose files exist at the Tau Ceti pin; the scan looks for declarations, not modules.

## Source issues

- none

## For the human reviewers

- **Licence.** `knutson-borel-weil` and `rainer-advanced-complex-analysis` are unpublished lecture notes linked from their authors' university pages, and `hormann-steinbauer-distributions` is a 2009 draft of lecture notes on an author's page (README References, lines 3743–3769; untouched by this change).
- **Licence.** `ballmann-kahler` (EMS, 2006) is linked from a third party's course page at people.maths.ox.ac.uk, not from the publisher or the author (README lines 2192 and 3764; untouched by this change).
