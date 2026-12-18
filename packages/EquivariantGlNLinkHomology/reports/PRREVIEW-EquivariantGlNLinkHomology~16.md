# Review of EquivariantGlNLinkHomology (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `84200f8`. The change is one clause in the opening of Layer 7, which says that GeometricTopology §6.6 owns the axioms of a slice-torus invariant, their consequences and the Milnor conjecture they imply. Section 6.6 at this head states all three, in the normalization (`ν ≤ 2g_s`, `ν(T(p, q)) = (p − 1)(q − 1)`) that Layer 7 uses: §7.2 gives the right-handed trefoil the value `2`. No other passage is affected; the dependency check, the automatic checks and the elaboration are clean. Accepted with no findings, no small corrections and one format note, the one the previous review of this same head made; nothing is left for a human to decide.

## N01 — The ownership section does not name GeometricTopology, although the new clause of Layer 7 gives it the slice-torus axioms

The "Owned elsewhere" list of Scope and ownership (the bullet at lines 957–960) hands the concordance statements about the Layer 7 invariants to downstream roadmaps and does not mention GeometricTopology §6.6, so the new ownership statement stands only in the opening of Layer 7 (lines 866–868). A clause in that bullet would put it where a reader looks for owners, for example "the axioms of slice-torus invariants and the Milnor conjecture they imply are GeometricTopology §6.6's".

## Previous findings

The previous review read this same head and had no findings and no small corrections. Its one format note is N01 above: not repaired, since the head has not changed, and not blocking.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Added clause: §6.6 holds "the axioms of a slice-torus invariant" | `T(2, 3)`, `T(1, q)` | (torus) `(2−1)(3−1) = 2 = 2g(T(2,3))`; `T(1,q)` unknot: `0·(q−1) = 0`; (slice) `2 ≤ 2g_s = 2` | §6.6 states (slice) and (torus) with these values | none |
| Added clause: "the Milnor conjecture they imply" (§6.6: `ν ≤ 2g_s`, `ν(T(p,q)) ≥ (p−1)(q−1)`) | `T(2, 5)`, `T(3, 4)`, `T(1, q)` | `T(2,5)`: `4 ≤ ν ≤ 2g_s ≤ 2g = 4`, `g_s = 2`; `T(3,4)`: `6`, `g_s = 3`; `T(1,q)`: `0 = 0` | `g_s = (p−1)(q−1)/2` each time | none |
| Same theorem, negative control `ν = −σ` (Check of §6.6) | `T(3, 7)`, `T(3, 4)` | `T(3,7)`: of 12 exponents `i/3 + j/7`, 10 lie in `(1/2, 3/2)`: `−σ = 10 − 2 = 8 < 12`; `T(3,4)`: all 6 inside, `−σ = 6 = 2·3` | hypothesis fails at `(3,7)`, holds at `(3,4)`, as §6.6 says | none |
| Added clause: "their consequences" (positive braids, crossing change) | `σ₁³` on 2 strands, `10₁₃₉` | `1 + 3 − 2 = 2 = 2g(T(2,3))`; `1 + 10 − 3 = 8 = 2·4`; trefoil to unknot: `2 − 0 ∈ [0, 2]` | agree | none |
| Layer 7 normalization against §6.6 (§7.2: `s̃_{P,α}` is `0` on the unknot, `2` on the right-handed trefoil) | unknot, right-handed trefoil | §7.2: `0`, `2`; §6.6 torus values `0`, `(2−1)(3−1) = 2`; Lewark–Lobb's `−½·2 = −1` | one normalization, so the pointer is coherent | none |
| §7.1 `j_r` (sampled target of the changed layer) | unknot at `N = 2`; right-handed trefoil at `N = 2`, `m = 1` | unknot `(−1, 1)`; trefoil `(1, 3)` (Check of §7.2), mean shift `2 = s_P^{(1)}` | agree with the torus value `2` | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 opening (added clause) | GeometricTopology §6.6 | yes, at this head ("Slice-torus invariants and the Milnor conjecture"); GeometricTopology is on main and this pull request adds the section | yes: the definition with (slice) and (torus), the Milnor theorem from `ν ≤ 2g_s` and the torus value, the consequences of the cobordism bound and for slice-torus invariants | an ownership pointer, not a *Needs:* item; GeometricTopology names nothing of this roadmap, so no cycle |
| Layer 7 opening (untouched clause of the changed sentence) | GlNLinkHomologyFunctoriality | yes, at its open head: Layer 9, §§9.2–9.5 | yes: slice-genus bounds of `j_r`, `s_N`, `s_2 = s`, slice-torus properties of the reduced, colored and `ℷ_N` invariants | a downstream consumer, not a supplier |

- Change set: one clause added to the opening paragraph of Layer 7 (README lines 866–868); 0 headings, layers, items, Checks or Lean declarations removed, renumbered or added; `Suggested.lean` unchanged. Outside the folder the pull request changes only CombinatorialHeegaardFloer and GeometricTopology, its own folders.
- Affected passages read: the Summary (lines 54–61), the "Owned elsewhere" bullet (lines 957–960), Layer 7 §§7.1–7.2. None contradicts the clause: Lobb's `s_N` reaches the Milnor conjecture by satisfying the hypotheses of §6.6.
- Cross-roadmap citations resolved: 2 (the table above). GeometricTopology §6.6 read in full at this head; on main the last section of that layer is §6.5, so §6.6 is the next free id.
- Open pull requests changing this folder: the SoergelBimodules pull request (the Lewark bullet of the excluded theories only) and the LinkDiagrams extraction. The latter drops KhovanovHomology §§1.6 and 7.3, which this README cites in untouched text (Conventions 7, §2.1, Layer 2 Dependencies), and rewrites those citations in this README itself (to LinkDiagrams §§1.6, 1.8, 3.3); both merge cleanly with this head, so this folder needs no change and cannot cite LinkDiagrams before it is on main.
- Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; a note on the bare `import Mathlib` is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else; 8 declarations, none with a lost section binder, all as at the merge base.
- Pull request text: the description's sentence on this folder ("EquivariantGlNLinkHomology's Layer 7 points there for the axioms") agrees with the head; it removes no section or declaration and adds no *Needs:* supplier of this roadmap.

Overlap check: read GlNLinkHomologyFunctoriality (open; Layer 9 and its ownership), EquivariantKhovanovHomology (open; scope) and Foams (main; as cited). Nothing this roadmap owns is shared. The slice-torus axioms and the Milnor deduction, which this change assigns to GeometricTopology §6.6 (on main), are also stated in the open GlNLinkHomologyFunctoriality §9.3; the owner is GeometricTopology, and citing it is a revision of that open roadmap, not of this folder.

Source independence: changed passages only; 1 passage compared (the added clause), which cites no source and shares with the literature only the names "slice-torus invariant" and "Milnor conjecture". Largest share of locators as at the merge base (Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb, about a dozen each). No layer added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016), the inputs of the sl(N) slice-genus bounds and of slice-torus invariants (Livingston 2004, Lewark 2014), whose axioms GeometricTopology §6.6 holds. Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the README and its sources.

Scope: mainstream mathematics — headline targets carried by Ehrig–Tubbenhauer–Wedrich, Proc. London Math. Soc. 117 (2018); Rose–Wedrich, Geom. Topol. 20 (2016); Lewark–Lobb, Proc. London Math. Soc. 112 (2016), venues read from the arXiv journal references; no cited author is the pull request's author; the change adds no target or source.

## Not verifiable

- Lewark (arXiv:1310.3100v3), the Definition in §1, and Livingston (Geom. Topol. 8, 2004), Theorem 1, which GeometricTopology §6.6 cites for its normalization: this folder's clause cites neither and they were not opened here; the clause is checked against §6.6 as written.
- The seeded sample outside Layer 7 (§§1.1–6.3) lies in untouched text the change does not affect; it was not reopened.

## Source issues

- none

## For the human reviewers

- none
