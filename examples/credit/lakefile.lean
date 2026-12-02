import Lake
open Lake DSL

/-! The credit example (Spike S1) as its own Lake package, built against
    `aeyakovenko/lean-svm` pinned at the exact commit the spike was written
    for. Kept separate from the root package so that a bare `lake build` at
    the repo root stays dependency-free.

      cd examples/credit && lake build      # fetches lean-svm @ 0b534f9d once -/

package credit

require «lean-svm» from git "https://github.com/aeyakovenko/lean-svm" @ "0b534f9df7dbb53c39579a1c89f827b26ae20e42"

@[default_target]
lean_lib Credit
