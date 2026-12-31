# Review of TwistedAutomorphicDescents (pull request #10617 at fb62941)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b346716`. The change adds one supplier citation to §0.3 (OrthogonalConjugacyClasses §§5.1–5.5, a roadmap this pull request adds), a contract paragraph for it, and narrows one inherited supplier contract; the cited sections exist at this head and state what §0.3 uses in the orthogonal branch, and the Bessel-partition instances computed on both sides agree. Accepted, with no finding; four small corrections and one format note, none blocking (two of the five concern untouched text). Nothing is left for a human to decide beyond final approval.

## C01 — The narrowed contract can be read as dropping the orthogonal Galois-stable comparison, which the new supplier does not state

In `## Exact supplier contracts`, under LieHighestWeightPartII (TauCetiRoadmap/TwistedAutomorphicDescents/README.md, line 1102), the sentence now opens "For unitary and symplectic groups, extend the geometric orbit carrier … and distinguish geometric, Galois-stable and rational conjugacy". Read with the opening clause governing both verbs, nothing is left responsible for the orthogonal half of what §0.3 asks ("distinguish a geometric orbit, a Galois-stable geometric orbit and an orbit of G(F)"), and the pull request's description says the opposite: that the remaining contract covers "unitary/symplectic groups and Galois-stable vs geometric orbit comparison".

OrthogonalConjugacyClasses §§5.1–5.5 give the rational `O(V)`- and `SO(V)`-classes and, applied over an algebraic closure, the geometric ones, but they say nothing about the Galois action on the two geometric very-even `SO` orbits, and that roadmap's scope excludes Galois cohomology of orthogonal groups. Instance: `K = ℝ`, signature (3,1), partition [2,2]. Its §5.3 and its worked example give no rational element (the space is not hyperbolic); over ℂ there are two `SO₄`-orbits, which complex conjugation exchanges, so neither is Galois-stable. That last fact is what §0.3's Check "nor assumed individually F-stable" rests on, and neither supplier is asked for it under the narrow reading.

The smallest change is to split the sentence: for unitary and symplectic groups, extend the carrier to rational orbits and localization; for every classical group, the orthogonal ones included, compare geometric, Galois-stable and rational orbits (for orthogonal groups: the Galois action on the two very-even labels when the discriminant is not a square).

## C02 — The new supplier edge is recorded differently in three places

§0.3's `*Needs:*` line (line 117) cites OrthogonalConjugacyClasses §§5.1–5.5; the contract paragraph (line 1108) and the supplier's own consumer entry add §1.1 for scalar extension, which §0.3 uses for "its localization"; the Layer 0 `### Dependencies` paragraph (line 181), which lists every other supplier of §0.3, does not name OrthogonalConjugacyClasses at all. A reader of the layer's dependencies therefore misses the supplier. Add "OrthogonalConjugacyClasses §§5.1–5.5" to the Layer 0 Dependencies, and either add §1.1 to the `*Needs:*` line or drop it from the contract (§5.1 already states compatibility of the multiplicity spaces with extension of scalars).

## C03 — The edited contract is still a request to a supplier

The paragraph at line 1102 remains a "must provide" contract (`gap:rational-nilpotent-orbits`), now for the unitary and symplectic cases; it was on `main` and the change narrows it, so it does not block. The repair is the same as for the orthogonal part, which this pull request has done properly: state the remaining statement in its supplier as a new section at the end of the layer it belongs to (or here, if it is special to twisted descent) and cite it. The roadmap carries 18 such contracts in all; the other 17 are untouched and belong to a separate pull request. Note also that this roadmap treats only special orthogonal and unitary groups, so "symplectic" in the narrowed sentence asks for more than any section here uses.

## C04 — Untouched text: two dependency lists use a singular section sign for two ids (README.md, §5.4 dependencies at line 705 and Layer 5 Dependencies at line 837)

"ModularityAndLanglandsExtensions §3.17 and 3.23" leaves the second id without a sign, so it can be read as a section of this roadmap. "ModularityAndLanglandsExtensions §§3.17 and 3.23" is unambiguous. The pull request did not write these lines; this is for a separate pull request.

## N01 — Untouched text: extraction-line locators (README.md, for example §3.5 at line 501)

"JZ2020 line 2223" and some sixty similar references name lines of a text extraction a reader does not have; the accompanying theorem, equation and page locators suffice. For a separate pull request.

## Previous findings

The previous review (of another pull request, at 26b4db1) had no P1 or P2 finding. Its remarks all lie in text this change does not touch:

- C01 there (the two factor contracts at lines 1133–1135 of that head remain requests): not repaired; untouched here, covered by C03's count of inherited contracts.
- C02 there ("ModularityAndLanglandsExtensions §3.17 and 3.23"): not repaired; untouched, C04 above.
- N01 there ("JZ2020 line 2223"): not repaired; untouched, N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 orthogonal branch against OrthogonalConjugacyClasses §5.2 (existence and uniqueness) | partition [2ℓ+1, 1^(d−2ℓ−1)], ℓ≥1 | supplier: m_(2ℓ+1)=1, m_1=d−2ℓ−1, V ≅ ℓH ⊥ (−1)^ℓ⟨a⟩ ⊥ q_1; here: V = H^ℓ ⊥ Fw ⊥ w^⊥, dims 2ℓ+1+(d−2ℓ−1)=d | agree: a ↔ (−1)^ℓ Q(w) mod squares, q_1 ↔ w^⊥ | none |
| §0.3 Check d=4, ℓ=1 over ℝ against §5.2 Check, signature (2,2), [3,1] | w of value 1 and −1 | here: 2 classes, w^⊥ = ⟨−1⟩, ⟨1⟩; supplier: ⟨−a⟩ ⊥ ⟨d⟩ ≅ H, a=d=±1, 2 classes | 2 = 2 | none |
| §0.3 Check "several rational orbits per partition" against the supplier's Layer 5 example | V ≅ 2H ⊥ ⟨1⟩, [3,1,1] | classes ↔ square classes of K^×: 2 over ℝ, 1 over ℂ | consistent | none |
| G(F)-orbits versus O(V)-orbits for Bessel partitions, §5.3 | [2ℓ+1,1^k] has an odd part | splits iff all parts even: no split, so SO(V)- and O(V)-classes coincide | consistent with G=SO(V) | none |
| very-even labels, §5.3 against the Check of §7.5 | dim 8, [4,4]; dim 4, [2,2] | supplier: both split into 2 SO-classes, V hyperbolic; here: two [4,4] labels | 2 = 2 | none |
| Galois-stable versus geometric, orthogonal case | ℝ, signature (3,1), [2,2] | rational classes 0 (not hyperbolic); geometric SO₄(ℂ)-orbits 2, exchanged by conjugation; supplier states only the first | not supplied | C01 |
| form conventions of the two roadmaps | B(e,f)=1 hyperbolic pair | here Q(v)=B(v,v), polar 2B, Q(e+f)=2; supplier b(x,x)=Q(x), polar 2b | same | none |
| Bessel partition §0.2 (cited by the changed line) | d=5, ℓ=1; d=4, ℓ=2 | [3,1,1]: size 5, length 3=d−2ℓ; 2ℓ+1=5>4 inadmissible | as stated | none |

Needs citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | OrthogonalConjugacyClasses §§5.1–5.5 | yes, at this head (README lines 335–437) | yes for rational O(V)/SO(V) nilpotent classes, multiplicity forms, splitting, scalar extension; not the Galois action on very-even labels | C01, C02 |
| 0.3 | GanGrossPrasadUnitaryGroups §§1.1–1.3 | yes, on main | yes (unitary pairs, Bessel subgroups and characters, transport) | untouched |
| 0.3 | NilpotentOrbits §0.3, §2.4 | yes, on main | geometric orbits only; the rational part is the inherited contract | untouched, C03 |
| 0.3 | LieHighestWeightPartII §§2.1–2.2 | yes, on main | yes (orthogonal and symplectic partitions) | untouched |
| 0.3 | NilpotentOrbits §4.1 | yes, on main | yes (Jordan types) | untouched |
| 0.3 | AutomorphicFormsOnReductiveGroups §§4.1–4.2 | yes, on main | partly; the Fourier-support part is an inherited contract | untouched |

- Previous findings: none blocking; three earlier remarks, all in untouched text, not repaired.
- Source locators: 0 added or changed; no sampled target lies in the changed passages (the Needs line of §0.3 and two contract paragraphs). JZ2020's first page read for the venue.
- Cross-roadmap citations resolved: 6 (table above); library declarations opened: 0 (the change names none).
- Automatic checks at this head: all passed. Dependency check rerun: `depcheck: 165 roadmaps, 1150 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against b346716c03ed (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/TwistedAutomorphicDescents/Suggested.lean exits 0 with no warning; the file is unchanged and declares nothing, so no signature or one-tactic probe applies. `core = true` is present.
- Fingerprints: `TwistedAutomorphicDescents.0.3` recorded `editorial`; main and head differ only in the Needs line, the statement, hypotheses and Checks are identical, so the kind is right.
- Record and outside changes: 8 layers at the merge base, 8 at the head, no item removed; the diff outside this folder, the added supplier folder and the record file is empty.
- Filed text: none found.

Downstream use: not repeated (review of a change; no statement changed).

Overlap check: read GanGrossPrasadUnitaryGroups, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory (main); nothing shared with the changed passages. A search of main and the open heads for the multiplicity-space classification of nilpotent elements of `so(V)` finds only OrthogonalConjugacyClasses in this pull request, which owns it; LieHighestWeightPartII and NilpotentOrbits own the geometric orbits. The other open pull request that changes this folder merges cleanly by the worker's computation; its head was not read.

Source independence: changed passages only: 3 passages compared with 1 source (JZ2020 §§2.3–2.4), none shared; no locator, source or layer added, so the arrangement was not compared; largest share JZ2020, as on main.
Research link: The roadmap builds the twisted automorphic descent and reciprocal Bessel-period nonvanishing of Jiang–Zhang (2020), on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and references and JZ2020's abstract.
Scope: mainstream mathematics — the change adds no section, target or source, only a supplier citation; the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no source this folder cites is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- GRS2011 is settled as uncertified and cited by locator only; no changed passage uses it.
- The sources behind OrthogonalConjugacyClasses §§5.1–5.5 (Springer–Steinberg, Jantzen, Waldspurger) were not opened here: that folder has its own review. The instances in the table were computed from its statements.
- The clean merge with the other open pull request that changes this folder was not compared by hand.

## Source issues

- none

## For the human reviewers

- none
