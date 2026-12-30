# Review of FormalConnectionsOpers (pull request #10413 at 5138c2e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `48c660c`. The corrected canonical-coordinate law agrees with Frenkel and with explicit gauge, scalar-operator and dual-number computations; its supplier, fingerprint classification and compatibility with the existing coordinate conventions were checked. Accepted with no findings, one small correction concerning untouched text, and no format notes. No decision beyond the usual human final approval is requested.

## C01 — Untouched text: Suggested.lean, line 163, repeats the pinned cyclic-vector theorem

The admitted target in `TauCetiRoadmap/FormalConnectionsOpers/Suggested.lean`, line 163, now asks for a result the pinned library already proves. `TauCeti.exists_cyclicVector` in `TauCeti/RingTheory/Derivation/CyclicVector.lean`, line 233, has the same conclusion and characteristic-zero, nonzero-derivation hypotheses; its Leibniz structure at line 85 is supplied by `⟨hD⟩` from this file's predicate. The proposed proof is `exact TauCeti.exists_cyclicVector F hd D ⟨hD⟩` after importing that module. This is unrelated to the coordinate-law change: in a separate progress PR, name the existing declaration in README §6.2 and remove its admitted restatement from `Suggested.lean`, keeping the README's full mathematical statement.

## Verified sound

In the table, `η² = 0`, `Sφ = φ‴/φ′ − (3/2)(φ″/φ′)²`, and `r = φ″/φ′`. The `PGL₃` basis is `e = 2(E₁₂ + E₂₃)`, `e² = 4E₁₃`, with canonical coordinates `(q,w)`.

| Statement | Instances tried | Values on one side | Values on the other | Result / change |
| --- | --- | --- | --- | --- |
| §5.1: restoring gauge is exponential in `e` | `φ=t+t²`; principal triple; arbitrary commuting `V_can` coefficients | `Ad(exp(re/2))f=f+rh/2−r²e/4`; gauge derivative `r′e/2` | Cartan term cancels; remaining correction `(r²/4−r′/2)e = 3e/(1+2t)²` | Equals `−Sφ·e/2`; unchanged coefficients off `e` |
| §5.1: higher canonical coordinates are primary | `PGL₃`, `q=t,w=t²`, `φ=t+t²`, evaluate at `t=1` | Direct matrix gauge: `[[0,110/3,432],[1,0,110/3],[0,1,0]]` | Coordinates `(55/3,108)`; `9·2−(−2/3)/2=55/3`, `27·4=108` | Exact rational matrix calculation agrees |
| §5.1: centralizing the slice | Same `PGL₃` example; `g=1+e/3+e²/18` | `g e² g⁻¹ = 4E₁₃` | `e² = 4E₁₃` | No mixing into the degree-three coordinate |
| §5.1: only the coordinate of `e` is projective, including semisimple products | `PGL₂×PGL₂`, basis `(e₁+e₂,e₂)`, zero oper; `φ=t+ηt³` | Two factor coordinates become `(−3η,−3η)` | Coordinates in the chosen basis become `(−3η,0)` | Other degree-two coordinate has no Schwarzian correction |
| §5.1: infinitesimal density law | Weight three, `q=t⁻¹`, `ε=t²`, `φ=t+ηt²` | `(φ′)³q(φ)=t⁻¹+5η` | `εq′+3ε′q=−1+6=5` | Holds over nonreduced coefficients |
| §5.1 and §5.4: projective sign | `q=0`, `ε=t³`, `φ=t+ηt³` | `Sφ=6η`; transformed coordinate `−3η` | `δq=−ε‴/2=−3` | Negative sign agrees with (3.5-11) |
| §5.1 and §5.3: scalar coefficients need not be primary | `PGL₃`, `q=t,w=0`, `φ=t+ηt²`; scalar operator `∂³−4q∂+4w−2q′` | New constant coefficient `−2−20ηt` | A primary weight-three coefficient would be `−2−12ηt` | Difference `−8ηt`; canonical and scalar coordinates differ |
| §1.2 / §5.1: right action convention | Weight three, `q=1`, `φ=2t`, `ψ=t+t²` | Successive pullbacks give `8(1+2t)³` | Pullback by `φ∘ψ` gives `8(1+2t)³`; reversed order gives `8(1+4t)³` | Correct composition order retained |
| §5.2: coordinate pullback on Laurent stages | Weight three, `q=t⁻²`, `φ=2t`, pole bound `N=2` | `(φ′)³q(φ)=8/(4t²)=2t⁻²` | Coefficient `q₋₂=2`; coefficients below `−2` vanish | Stage and evaluation compatibility retained |
| §7.3: compatibility of the rank-one infinitesimal action | `q=0`, `ε=t³` | §5.1 gives `δq=−3` | `P₀(ε)=−ε‴/2=−3` | Existing Hamiltonian sign agrees |
| C01: cyclic-vector target and library statement | `F=ℚ(t)`, componentwise derivative on `F²`, `v=(1,t)`; also zero module | Columns `(1,t),(0,1)` have determinant `1`; zero module has empty basis | Library conclusion has the same two columns and determinant `1`; empty family independent | Same statement; library additionally permits infinite-dimensional carriers |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | ReductiveGroups Layer 4 | yes, main, README lines 2352–2522 | yes: §4.3 supplies cocharacters and their perfect pairing | The principal element `ρ^∨=h/2` is constructed in this roadmap's §4.3, lines 1377–1385; adjointness makes it integral. |

- Previous report: “no finding, no small correction, no format note”; none required repair. That report concerned #4352 at `e229a4b`; its terminology question does not concern this change.
- Source locators: Frenkel2007 §4.2.3, (4.2-3) and Lemma 4.2.1, pp. 110–112; §4.2.4, (4.2-6)–(4.2-8), p. 114; §4.2.5, (4.2-13)–(4.2-14), pp. 116–117; §3.5.7, (3.5-11)–(3.5-12), pp. 96–98. Seeded targets were checked only where relevant to this change: §1.2's density convention, §5.3's scalar model and §7.3's sign; other sampled targets are untouched and unaffected.
- Library comparison: four declarations opened at the pin: `IsDifferentialModuleMap` and `exists_cyclicVector`, `TauCeti/RingTheory/Derivation/CyclicVector.lean:85,233`; `isSl2Triple_twoWeylVector_flip_sum`, `TauCeti/Algebra/Lie/Sl2/Principal.lean:212`; `IsSolution.schwarzian_div`, `TauCeti/Analysis/ODE/Complex/Schwarzian.lean:74`. The latter two supply a principal triple and an analytic scalar identity, not the general formal oper action.
- Record and ownership: nine existing layers and all section ids retained; no Lean declaration or supplier added or removed; no changes outside the folder except its fingerprint record. The one changed fingerprint, §5.1, is correctly `strengthened`: the exact density law replaces unspecified gauge corrections. Metadata has `core = true`. Open #6810 changes the folder without a conflict; no cited id is dropped by the listed open revisions.
- Headline declarations: the unchanged module states regular-frame classification, loop factorization and cyclic vectors, and names the missing carriers for Drinfeld–Sokolov normal form and general oper reduction. A scratch copy with `#check @name` for all nine declarations elaborated successfully; all nine signatures were compared with the README, with no lost binder found. No new headline or stand-in is introduced.
- Automatic checks: all supplied checks passed, including the targeted build and supplier-gap check. Independent `lake env lean` elaboration exited 0 with only the three expected `sorry` warnings. Dependency output: `depcheck: 158 roadmaps, 1092 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Pull-request prose: the title and explanation describe the sole §5.1 correction accurately; there are no removed headings, declarations or suppliers to disclose. The separate implementation link could not be verified, as noted below.
- Filed text: none found.

Overlap check: read AffineLieAlgebras and GeometricRepresentationCategories on main and at #6810, and ReductiveGroups on main and at #10191, #10315 and #3027. FormalConnectionsOpers owns opers and their coordinate action; AffineLieAlgebras consumes them for the critical centre, GeometricRepresentationCategories for categorical transport; ReductiveGroups owns the supplied tori and cocharacters. No second owner of the changed construction was found in the object searches of main, open roadmaps and board packages.

Source independence: changed passages only; 3 passages compared with 1 source, Frenkel2007, without copied expression; largest share: Frenkel2007, 1 of 1 added locators (§4.2.4). Arrangement not compared: no layer was added, removed or reordered.

Research link: The README places coordinate-independent opers in critical-level representation theory. Frenkel (2007), §4.3, identifies oper function algebras with critical centres; AffineLieAlgebras consumes that coordinate action for its Feigin–Frenkel comparison. This line rests on the README and the source text.

Scope: mainstream mathematics — a correction to an existing algebraic-geometric target, without a new target or source. Frenkel, *Langlands correspondence for loop groups* (Cambridge University Press, 2007), §4.2.4; venue verified on the [author's book page](https://math.berkeley.edu/~frenkel/NEWBOOK/).

## Not verifiable

- The description's assertion “Tau Ceti proves this law” links to TauCeti pull request 20438; its page was inaccessible through the web tool. The mathematical correction was independently verified against Frenkel and the computations above.

## Source issues

- none

## For the human reviewers

- none
