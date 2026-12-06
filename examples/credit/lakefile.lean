import Lake
open Lake DSL

/-! The credit example (Spike S1) as its own Lake package, built against
    `aeyakovenko/lean-svm` pinned at the exact commit the spike was written
    for. Kept separate from the root package so that a bare `lake build` at
    the repo root stays dependency-free.

      cd examples/credit && lake build      # fetches lean-svm @ f0de151e once -/

package credit

require «lean-svm» from git "https://github.com/aeyakovenko/lean-svm" @ "f0de151ed2fea5da2008f1e67fd3383d6a499d3d"

@[default_target]
lean_lib Credit
