# Review of BiserialAlgebras (pull request #9357 at d130ecf)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 198 changed lines since `83b55e7`. I checked the ten new sections 4.3–4.12, the new worked examples, the three new Lean declarations, the supplier citations and the sources that could be read; the mathematics of the new sections held up under every instance I computed. One finding blocks: §4.3 and the supplier table cite QuiverRepresentations Layer 3 for bound representations and their comparison with modules, which that layer does not state. There are five small corrections and three format notes, none blocking, and the human reviewers have four facts to weigh (two unread paywalled sources, own deductions, unverified venues).

## R01 (P2) — QuiverRepresentations Layer 3 does not state bound representations or their comparison with modules, which §4.3 and the supplier table cite it for

An implementer of the push-down M(F) who opens the cited layer for the passage from a representation of Q killed by I to a module over C = 𝕜Q/I finds nothing there, and the supplier table records a contract the supplier does not have. The `*Needs:*` line of §4.3 (line 192) reads "QuiverRepresentations Layer 3 for bound representations", and the new table row (line 528) gives that layer's content as "Bound representations and the comparison with modules".

On `main`, QuiverRepresentations Layer 3 consists of §3.1 (covers, envelopes, Morita reduction), §3.2 (existence of an admissible presentation, the Ext-quiver, and that a bound quiver algebra is basic with radical the image of the arrow ideal) and §3.3 (Cartan and Euler matrices). The equivalence between representations and modules is its §1.1, and only for the path algebra; no section treats representations annihilated by an ideal. The pinned Tau Ceti has `TauCeti.IsAdmissibleIdeal` and its quotient API under `RepresentationTheory/Quiver/AdmissibleIdeal`, but no comparison of that kind either.

The smallest change: cite what is used where it is stated, QuiverRepresentations §1.1 for the representation–module equivalence and QuiverRepresentations §3.2 for bound quiver algebras and admissible ideals, in the `*Needs:*` line and in the table row, and say in §4.3 that the descent to 𝕜Q/I of a representation annihilated by I is proved here (it is one step: a module over a ring killed by a two-sided ideal is a module over the quotient).

## C01 — `TreeOverlap.componentCoordinates` is a statement about an arbitrary setoid and subset, not about trees, windings or modules

The theorem (`Suggested.lean` line 313) says that functions on ι constant on the classes of a setoid and zero on a set `bad` correspond to functions on the classes that avoid `bad`. It is true (I checked ι empty, `bad` everything, and the zero ring: both sides are then zero), but it mentions none of the roadmap's objects, so as an acceptance test it does not test §4.4. The module docstring already says the full Hom comparison is not statable at the pins. Would you mark the declaration in its docstring as an auxiliary coordinate step rather than a headline, or keep the statement in §4.4 only?

## C02 — The algebraically closed hypothesis of §4.12 is not used by the statement as §4.5 sets it up

§4.5 proves, over any field, that Xᵣ is a brick exactly when r = 1 and the band has no admissible open self-overlap, a condition on the band alone. A band with a brick module then gives a brick M(b, 𝕜[t]/(f)) for every monic irreducible f with f(0) ≠ 0, and every field has infinitely many of those; the converse in §4.12 is the word argument on strings, which does not see the field. So "finitely many bricks exactly when no band module is a brick" appears to hold for every field, with the cited source covering the algebraically closed case. I did not write out the converse over a general field, so this is an offer: state §4.12 over an arbitrary field with the source's case as the specialisation, or say which step needs the closure.

## C03 — The new title of Layer 4 changes its heading anchor and keeps no anchor for the old one

The layer keeps its id and its sections 4.1–4.2, but "Layer 4: special-biserial modules and their homomorphisms" is now "Layer 4: Tree modules and the representation theory of special biserial algebras" (line 144), so a link to the old heading no longer resolves. No roadmap on `main` links to it today. Put a line `<a id="layer-4-special-biserial-modules-and-their-homomorphisms"></a>` before the heading.

## C04 — ArtinAlgebras §1.5 is about projective covers of functors, while §4.6 uses projective covers of modules

The `*Needs:*` line of §4.6 (line 226) cites "ArtinAlgebras §§1.5 and 4.1–4.2". ArtinAlgebras §1.5 defines a projective cover of a finitely generated functor `(-, P) → F`; the module-level cover and the minimal projective presentation that §4.6 takes are in ArtinAlgebras §4.1 (with `TauCeti.exists_projectiveCover`), which the same line cites, so nothing is unsupplied. Drop §1.5 from that line, or say that the functor-level statement is what is meant. The table row at line 529 lists §1.5 for "covers" in the same way.

## C05 — The longest-path rule of §4.6 does not say whether projective summands are vertices of the graph

"A reachable cycle gives infinite projective dimension, otherwise compute the longest path from X" (the Iteration paragraph, line 222). If ΩX is projective and nonzero, the projective dimension is 1; the longest path from X has length 1 only when the projective summands of syzygies are vertices of the graph, and length 0 when the graph is on nonprojective types. Say which graph is meant (projective types included as sinks), so the count is not off by one.

## N01 — The entries [CPS] and [STV] give an arXiv link only

[STV] has no title, and neither entry has a year or journal, unlike the other references. The arXiv page of [STV] says it is to appear in Mathematische Zeitschrift; give both published references.

## N02 — The `*Needs:*` paragraphs of §§4.3–4.12 also hold source locators and remarks

For example "Source [Kr91, pp. 187–188]. The base-ring version follows by the indicated coordinate calculation." in §4.3 and "No symmetry or self-injectivity of A is assumed." in §4.8. The earlier sections put sources on a `Sources:` line; moving these sentences out leaves the paragraph with prerequisites only.

## N03 — The opening Summary does not mention the almost-split sequences, tree modules or brick finiteness

A reader of the Summary alone would not learn that Layer 4 now carries them; one clause would do.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3 line windings are the words of 3.1; trees over a string algebra are lines | middle vertex with two entering arrows; trivalent vertex 2-in/1-out | local injectivity gives α ≠ β, the reduced-word condition; 2-in/1-out needs ba, ba′ ∉ I for a ≠ a′, excluded by 2.1 | holds | none |
| 4.4 retained components index Hom; coefficient equations | commuting with α on entries c(y,x) | matched edge: c(y,x)=c(y′,x′); unmatched leaving y: c=0; unmatched entering x′: c=0; no division used | holds over any commutative ring | none |
| 4.4 outward star example | X full star, Y fork | Hom(X,Y)=e₀Y=𝕜; Hom(Y,X)=0 since image of e₀ must kill the third arrow; component (0,0) fails the leaving test | agrees | none |
| 4.4 nilpotence of proper self-overlaps | component of (x,x) in S×S | unique lifting forces it into the diagonal; a product equal to the identity needs an automorphism of S over Q fixing a vertex, which is trivial | holds | none |
| `TreeOverlap.componentCoordinates` | ι=∅; bad=ι; R=0; a class meeting bad | both sides 0 in each; x vanishes on a class meeting bad because it is constant there | true; elaborated binders s, bad, R all present | C01 |
| 4.5 brick test | Kronecker line a b⁻¹; Xᵣ | pair (x₀,x₂) not retained (b leaves x₂, not x₀), End=𝕜; End-part of cyclic overlap 𝕜[t]/(fʳ), a field iff r=1 | holds | none |
| 4.6 syzygy of a string over B; 𝕜[x]/(xᴺ) | meeting of two arms; length r | generator u₁−u₂, continuations by distinct arrows (2.1); syzygy length N−r, period 2, or 1 when 2r=N | holds | C05 |
| 4.7 incoming rule for strings | A₂; A₃ (S₁, S₂, M(a)); A₃ with ba=0; Kronecker S₁ | A₂: P₁→S₁; A₃: P₁⊕S₂→M(a), kernel (0,1,1)=P₂; ba=0: S₂→P₁ only; Kronecker: two copies of M(ab⁻¹), kernel (3,2) | each is the known almost-split sequence | none |
| 4.7 band sequence | column (π,j), row (j,−π) | jπ−πj=0 on Vᵣ; dimensions (r−1)+(r+1)=2r; maps from Vₛ: s<r through j, s>r through π | exact, almost split | none |
| 4.8 extra sequence and LP=S, LU=0 | commutative diamond | P₁=(1,1,1,1), U=(0,1,1,1), middle P₁⊕S₂⊕S₃ (dim 6), P₁/S₄=(1,1,1,0); pa=λqa=0 gives LJ=0 | agrees; three middle summands | none |
| 4.9 valuation order and tube | Irr(X,Y); real Kronecker; Kronecker simple | (dim over F_Y, dim over F_X) equals ArtinAlgebras §5.1 (a,b); (1,1) with real dimension 2; (2,2) | conventions agree | none |
| 4.10 Auslander–Reiten formulas and inflation sequence | ArtinAlgebras §4.2; X=P/S, Y=rad P | D Ext¹(X,Y)≅Hom(Y,τX) mod injectives, as cited; Ext¹_B=0 (X projective over B), Ext¹_A≠0 | agree | none |
| 4.10 gentle overlap conditions against [CPS, Definition 3.1] | trivial overlap in 1→2←3 with X=(1,1,1), Y=S₂ | middle P₁⊕P₃, dimensions 3+1=2+2; "both recombinations strings" equals condition (iii) by gentleness | agrees | none |
| 4.10 repeated period | t=p in characteristic p | tᵖ−c=(t−c^{1/p})ᵖ: one block of length p, not p summands | README correct; the source is not | Source issues |
| 4.11 rigidity examples | two-cycle, rad²=0; two-cycle, length-three paths zero | no loop so Ext¹(Sᵢ,Sᵢ)=0, τS₁=S₂; ΩX=S₁, Hom(S₁,X)=0, so Ext¹(X,X)=0; map X→Y factors through P₂ | agree | none |
| 4.12 brick finiteness against [STV, Theorem 5.1, Lemma 5.2] | statement and proof route | source: τ-tilting finite iff no band brick, proof bounds string bricks; README states the brick count | supported; hypothesis wider than needed | C02 |
| 4.1, 4.2 (untouched, cited by 4.3–4.12) | ℝ-Kronecker checks | degree(f)·min(r,s)=2·2=4; consistent with residue field K of 4.5 | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | QuiverRepresentations Layer 3 | yes | no | R01 |
| 4.5 | ArtinAlgebras §§0.1–0.6 | yes | yes | local endomorphism rings, radical ideal |
| 4.6 | ArtinAlgebras §1.5 | yes | no, functor-level | C04; the use is covered by §4.1 on the same line |
| 4.6 | ArtinAlgebras §§4.1–4.2 | yes | yes | minimal presentation, transpose, τ = D Tr |
| 4.7 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | almost-split conflations, uniqueness, sink maps |
| 4.8 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | same |
| 4.9 | ArtinAlgebras §§0.6 and 5.1–5.3 | yes | yes | `TauCeti.irreducibleMorphismSpace`, valuation (a over target, b over source), multiplicities |
| 4.10 | ArtinAlgebras §§3.1 and 4.1–4.2 | yes | yes | Baer sum, both Auslander–Reiten formulas |
| 4.11 | ArtinAlgebras §4.2 | yes | yes | first formula |

- Previous review: it had no finding; its two repaired remarks are in text this change does not touch.
- Source locators checked against the text: [BR87] pp.162–166 and 166–173 (BR87 lines 454–752, page numbers from the running heads), [CPS] Definition 3.1 and Theorems A–E (CPS lines 73–181, 869–881), [STV] Lemma 5.2 and Theorem 5.1 (STV lines 384–423).
- Library declarations opened: `CategoryTheory.ShortComplex.IsAlmostSplit` (Tau Ceti `CategoryTheory/AlmostSplit/Sequence.lean`), `TauCeti.irreducibleMorphismSpace` (Tau Ceti `CategoryTheory/Preadditive/Radical/Quotient/Basic.lean`); no brick or bound-representation declaration exists at the pin.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 169 roadmaps, 952 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: ten `sorry` warnings, no error, no `set_option`, no sorry'd definition. The types of the three new declarations were compared with §4.4; the padding probe was decided by reading (the equivalence has to be constructed; no single tactic closes it).
- Record against `main`: no layer or item removed; Layer 4 keeps its id and 4.1–4.2 unchanged. Fingerprints: Layer 4 strengthened, 4.1, 4.2, [BR87] and [Kr91] editorial; each kind agrees with the text. No change outside the folder.
- Pull request text: title and description agree with the head.
- Downstream use: the almost-split sequence ending at P/S, 5 clauses: exceptional P → §2.2; rad, soc and the branches → §4.8; almost split → ArtinAlgebras §3.3; τ(P/S) ≅ rad P → §4.6 with ArtinAlgebras §4.1; exhaustion → §§4.1, 4.7.
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras and SpeciesAndHereditaryArtinianRings on `main`, and searched the open revisions of QuiverRepresentations by object; the general Auslander–Reiten theory stays with ArtinAlgebras and is cited; nothing shared.

Source independence: changed passages only; 9 passages compared with 3 sources ([BR87], [CPS], [STV]), none shared; the change adds, removes and reorders no layer, so the arrangement was not compared; [Kr91] and [CB89M] could not be read.

Research link: The new sections state the tree-module Hom basis (Crawley-Boevey 1989, Krause 1991), the almost-split sequences of string algebras (Butler–Ringel 1987), extension bases for gentle algebras (Çanakçı–Pauksztello–Schroll) and brick finiteness of special biserial algebras (Schroll–Treffinger–Valdivieso); rests on the README's references and the three texts read.

Scope: mainstream mathematics — Butler–Ringel, Comm. Algebra 15 (1987); Krause, J. Algebra 137 (1991) and Crawley-Boevey, J. Algebra 126 (1989), both by their Elsevier DOIs; [CPS] and [STV] read on arXiv, [STV] marked there as to appear in Math. Z.; the journal of [CPS] was not verified.

## Filed text

Filed text: none found.

## Not verifiable

- [Kr91] pp.187–193 (windings, admissible triples, block propagation, cited in §§4.3–4.4): the DOI is paywalled and the repository copy is on a host with no licence class; not read.
- [CB89M] pp.259–263 (tree maps, cited in §4.4): paywalled; not read.
- [BR87]: read from an image-only scan by OCR; the page ranges and the order of the argument were confirmed, the displayed formulas of the canonical sequences were not legible.

## Source issues

- **Error** in CPS at Theorem D, p. 4 of the arXiv text: the source says the middle term is a direct sum of t quasi-simple band modules at the t distinct t-th roots of a scalar; it should be the band module of the companion operator of xᵗ−c, which has fewer, longer summands when the characteristic divides t; affects a stated result.

## For the human reviewers

- Licence: [Kr91] links a Paderborn University Library record and PDF (README references); the host could not be classified and the text was not read.
- Licence: [BR87] was read from the German National Library scan linked in the README references.
- Scope: several statements of §§4.4–4.10 are given as the roadmap's own deductions, not located in a source: the nilpotence bound, the syzygy iteration rules, the commutative-ring form, the inflation sequence, and the arbitrary-field forms.
- Scope: [CPS] and [STV] are cited by arXiv link only (README references); the journal of [CPS] was not verified.
