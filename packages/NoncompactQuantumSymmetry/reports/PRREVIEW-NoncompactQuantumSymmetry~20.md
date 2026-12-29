# Review of NoncompactQuantumSymmetry (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains after an incremental re-review of 0 changed lines since `ff00df2`. The title and description accurately describe this folder's revision, and the dependency, section and Lean checks pass. Three carried small corrections on inherited text and one format note remain, none blocking; no specific question remains for the human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, Layer 6 Dependencies omit M3.4's disintegration supplier

The Dependencies at line 2238 omit VonNeumannAlgebras, although M3.4 explicitly uses and cites V4.0.Decomposition at lines 2147 and 2172. Adding that supplier to the layer's Dependencies would make the lists agree. This is inherited text, for a separate pull request.

## C02 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, the compact-finite supplier gap already has an owner on main

The inherited `gap:banach-gfinite-density` remains at lines 678, 975, 1026, 9326 and 9501. `TauCetiRoadmap/RepresentationTheory/CompactGroups/README.md`, lines 820–827, directs this interface to CompactGroupsPartII §2.1; that section states both the field-general finite-orbit-span submodule and its density for strongly continuous complex Banach representations of compact Hausdorff groups. A separate pull request can replace the gap references with CompactGroupsPartII §2.1.

## C03 — Untouched text: `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, Layer 9's radial normalization needs parentheses

At line 6115, `g(x)=f(x/2)√x/2` is unitary from L²(E dE) to L²(dx) only with the factor `(√x)/2`. For `f=1_[1,2]`, the input squared norm and this output squared norm are both 3/2; the reading `√(x/2)` gives 3. Writing `(√x)/2` removes the ambiguity. This is inherited text, for a separate pull request.

## N01 — The new sections retain redundant labels and an older cross-reference

In `TauCetiRoadmap/NoncompactQuantumSymmetry/README.md`, M3.4 and M3.5 repeat their headings as bold labels (lines 2133 and 2178); M3.3 retains its earlier inline *Needs:* sentence (2078), and its closing paragraph has a long line (2128). “M3's preceding ordinary/covered-circle character enumeration” (2159) could now name M3.1.

## Previous findings

The review of `ff00df2` had no R-numbered finding. Its nonblocking remarks remain:

- C01 — not repaired: Layer 6 Dependencies still omit VonNeumannAlgebras V4.0.Decomposition; carried above for a separate pull request.
- C02 — not repaired: the five inherited compact-finite gap references remain; CompactGroupsPartII §2.1 still supplies the interface.
- C03 — not repaired: the radial factor remains `√x/2`, without parentheses.
- N01 — not repaired: the repeated labels, inline needs sentence, long line and older M3 reference remain.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| M3.3 additive mass cocycle, within M3.1–M3.5 named by the description | Rotations identity; `(v,a,t)` along e₁: g=(2,0,0), h=(1,3,1), k=(0,1,2) | τ(g,h)+τ(gh,k)=8+12=20; τ(h,k)+τ(g,hk)=2+18=20 | Pass | None |
| Layer 9 radial normalization (C03) | f=1_[1,2], x=2E | Input: ∫₁² E dE=3/2; output: ∫₂⁴ x/4 dx=3/2; alternative factor gives ∫₂⁴ x/2 dx=3 | Correct reading is unitary | Parenthesize in a separate pull request |

Untouched statements' earlier adversarial rows stand as in the previous review, of `ff00df2`.

- Folder comparison: 0 changed lines since `ff00df2`; pins unchanged. Against the merge base: README alone, 41 insertions and 5 deletions, five added section headings, no removed layer or Lean declaration.
- Pull-request text: “NoncompactQuantumSymmetry: 6 → 5 (M3.1–M3.5)” matches the head; the prose allows the added *Needs:* paragraphs and narrowed citations. No correction required.
- Source locators newly checked: 0; no sampled target changed. Library declarations newly opened: 0; all 14 Lean declarations are unchanged.
- Cross-roadmap interfaces reopened for C02: 2, CompactGroups' ownership entry and CompactGroupsPartII §2.1 on main. No changed section requires a new supplier-citation table.
- Dependency check output: `depcheck: 168 roadmaps, 1155 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; the inherited gap is C02. Independent Lean elaboration exited 0 with only five `sorry` warnings, at lines 89, 137, 161, 234 and 273.
- Outside-folder changes: all are in the other roadmap folders assigned their own reviews or the named fingerprint-change record; no additional file changed. Filed text: none found.

Overlap check: reread the scopes of RelativisticQuantumFieldTheory, OperatorAlgebraDynamics and QuantumFoundations; noncompact induced models belong here, crossed products to OperatorAlgebraDynamics, operational models to QuantumFoundations, and free fields to RelativisticQuantumFieldTheory. No new overlap; the current overlap report lists no other pull request changing this folder or dropping an id it cites.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. No source or locator was added, and no layer was added, removed or reordered since `ff00df2`; the earlier arrangement assessment stands.

Research link: Mackey's imprimitivity theorem and semidirect-product machine (Mackey 1958; Echterhoff 2010), and the unitary duals of the Euclidean, Galilei (Bargmann extension; Brennich 1970), Poincaré and rank-one de Sitter groups (Arends–Bang-Jensen–Frahm 2024). Rests on the README's summary and references, and on Brennich pp.138–146 as read.

Scope: mainstream mathematics — the change adds no target or source. Unitary representation theory: Echterhoff's chapter (Birkhäuser Oberwolfach Seminars, per its first page), Brennich (Ann. IHP A 13, 1970, read at Numdam); Mackey (Acta Math. 99, 1958) as the README cites it, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge target, so no merged fingerprint report could be made; the record's kinds were not assessed.
- Mackey1958 remains settled as uncertified, cited by locator only; not reopened.

## Source issues

- none

## For the human reviewers

- none
