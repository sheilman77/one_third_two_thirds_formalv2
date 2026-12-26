import NOTT.JointRows
import NOTT.ComparableRows
import NOTT.Rectangle033
import NOTT.Rectangle034
import NOTT.Rectangle035
import NOTT.Rectangle036
import NOTT.Rectangle037
import NOTT.Rectangle038
import NOTT.Rectangle039
import NOTT.Rectangle040
import NOTT.Rectangle041
import NOTT.Rectangle042
import NOTT.Rectangle043
import NOTT.Rectangle044
import NOTT.Rectangle045
import NOTT.Rectangle046
import NOTT.Rectangle047
import NOTT.Rectangle048
import NOTT.Rectangle049
import NOTT.Rectangle050
import NOTT.Rectangle051
import NOTT.Rectangle052
import NOTT.Rectangle053
import NOTT.Rectangle054
import NOTT.Rectangle055
import NOTT.Rectangle056
import NOTT.Rectangle057
import NOTT.Rectangle058
import NOTT.Rectangle059
import NOTT.Rectangle060
import NOTT.Rectangle061
import NOTT.Rectangle062
import NOTT.Rectangle063
import NOTT.Rectangle064
import NOTT.Rectangle069
import NOTT.Rectangle070
import NOTT.Rectangle071
import NOTT.Rectangle072
import NOTT.Rectangle073
import NOTT.Rectangle074
import NOTT.Rectangle075
import NOTT.Rectangle076
import NOTT.Rectangle077
import NOTT.Rectangle078
import NOTT.Rectangle079
import NOTT.Rectangle080
import NOTT.Rectangle081
import NOTT.Rectangle082
import NOTT.Rectangle083
import NOTT.Rectangle084
import NOTT.Rectangle085
import NOTT.Rectangle086
import NOTT.Rectangle087
import NOTT.Rectangle088
import NOTT.Rectangle089
import NOTT.Rectangle090
import NOTT.Rectangle091
import NOTT.Rectangle092
import NOTT.Rectangle093
import NOTT.Rectangle094
import NOTT.Rectangle095
import NOTT.Rectangle096
import NOTT.Rectangle097
import NOTT.Rectangle098
import NOTT.Rectangle099
import NOTT.Rectangle100
import NOTT.Rectangle101
import NOTT.Rectangle102
import NOTT.Rectangle103
import NOTT.Rectangle104
import NOTT.Rectangle105
import NOTT.Rectangle106
import NOTT.Rectangle107
import NOTT.Rectangle108
import NOTT.Rectangle109
import NOTT.Rectangle110
import NOTT.Rectangle111
import NOTT.Rectangle112
import NOTT.Rectangle113
import NOTT.Rectangle114
import NOTT.Rectangle115
import NOTT.Rectangle116
import NOTT.Rectangle117
import NOTT.Rectangle118
import NOTT.Rectangle119
import NOTT.Rectangle120
import NOTT.Rectangle121
import NOTT.Rectangle122
import NOTT.Rectangle123
import NOTT.Rectangle124
import NOTT.Rectangle125
import NOTT.Rectangle126
import NOTT.Rectangle127
import NOTT.Rectangle128
import NOTT.Rectangle129
import NOTT.Rectangle130
import NOTT.Rectangle131
import NOTT.Rectangle132
import NOTT.Rectangle133
import NOTT.Rectangle134
import NOTT.Rectangle135
import NOTT.Rectangle136
import NOTT.Rectangle137
import NOTT.Rectangle138
import NOTT.Rectangle139
import NOTT.Rectangle140
import NOTT.Rectangle141
import NOTT.Rectangle142
import NOTT.Rectangle143
import NOTT.Rectangle144
import NOTT.Rectangle145
import NOTT.Rectangle146
import NOTT.Rectangle147
import NOTT.Rectangle148
import NOTT.Rectangle149
import NOTT.Rectangle150
import NOTT.Rectangle151
import NOTT.Rectangle152

namespace Insertion.Tables
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 30000

theorem all_mass {q : Input} (h : q ∈ mass) : Valid q := by
  simp only [mass,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Mesh.Rectangle033.valid
  · exact Mesh.Rectangle034.valid
  · exact Mesh.Rectangle035.valid
  · exact Mesh.Rectangle036.valid
  · exact Mesh.Rectangle037.valid
  · exact Mesh.Rectangle038.valid
  · exact Mesh.Rectangle039.valid
  · exact Mesh.Rectangle040.valid
  · exact Mesh.Rectangle041.valid
  · exact Mesh.Rectangle042.valid
  · exact Mesh.Rectangle043.valid
  · exact Mesh.Rectangle044.valid
  · exact Mesh.Rectangle045.valid
  · exact Mesh.Rectangle046.valid
  · exact Mesh.Rectangle047.valid
  · exact Mesh.Rectangle048.valid
  · exact Mesh.Rectangle049.valid
  · exact Mesh.Rectangle050.valid
  · exact Mesh.Rectangle051.valid
  · exact Mesh.Rectangle052.valid
  · exact Mesh.Rectangle053.valid
  · exact Mesh.Rectangle054.valid
  · exact Mesh.Rectangle055.valid
  · exact Mesh.Rectangle056.valid
  · exact Mesh.Rectangle057.valid
  · exact Mesh.Rectangle058.valid
  · exact Mesh.Rectangle059.valid
  · exact Mesh.Rectangle060.valid
  · exact Mesh.Rectangle061.valid
  · exact Mesh.Rectangle062.valid
  · exact Mesh.Rectangle063.valid
  · exact Mesh.Rectangle064.valid

theorem all_capped {q : Input} (h : q ∈ capped) : Valid q := by
  simp only [capped,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Mesh.Rectangle069.valid
  · exact Mesh.Rectangle070.valid
  · exact Mesh.Rectangle071.valid
  · exact Mesh.Rectangle072.valid
  · exact Mesh.Rectangle073.valid
  · exact Mesh.Rectangle074.valid
  · exact Mesh.Rectangle075.valid
  · exact Mesh.Rectangle076.valid
  · exact Mesh.Rectangle077.valid
  · exact Mesh.Rectangle078.valid
  · exact Mesh.Rectangle079.valid
  · exact Mesh.Rectangle080.valid
  · exact Mesh.Rectangle081.valid
  · exact Mesh.Rectangle082.valid
  · exact Mesh.Rectangle083.valid
  · exact Mesh.Rectangle084.valid
  · exact Mesh.Rectangle085.valid
  · exact Mesh.Rectangle086.valid
  · exact Mesh.Rectangle087.valid
  · exact Mesh.Rectangle088.valid
  · exact Mesh.Rectangle089.valid
  · exact Mesh.Rectangle090.valid
  · exact Mesh.Rectangle091.valid
  · exact Mesh.Rectangle092.valid
  · exact Mesh.Rectangle093.valid
  · exact Mesh.Rectangle094.valid
  · exact Mesh.Rectangle095.valid
  · exact Mesh.Rectangle096.valid
  · exact Mesh.Rectangle097.valid
  · exact Mesh.Rectangle098.valid
  · exact Mesh.Rectangle099.valid
  · exact Mesh.Rectangle100.valid
  · exact Mesh.Rectangle101.valid
  · exact Mesh.Rectangle102.valid
  · exact Mesh.Rectangle103.valid
  · exact Mesh.Rectangle104.valid
  · exact Mesh.Rectangle105.valid
  · exact Mesh.Rectangle106.valid
  · exact Mesh.Rectangle107.valid
  · exact Mesh.Rectangle108.valid
  · exact Mesh.Rectangle109.valid
  · exact Mesh.Rectangle110.valid
  · exact Mesh.Rectangle111.valid
  · exact Mesh.Rectangle112.valid
  · exact Mesh.Rectangle113.valid
  · exact Mesh.Rectangle114.valid
  · exact Mesh.Rectangle115.valid
  · exact Mesh.Rectangle116.valid
  · exact Mesh.Rectangle117.valid
  · exact Mesh.Rectangle118.valid
  · exact Mesh.Rectangle119.valid
  · exact Mesh.Rectangle120.valid
  · exact Mesh.Rectangle121.valid
  · exact Mesh.Rectangle122.valid
  · exact Mesh.Rectangle123.valid
  · exact Mesh.Rectangle124.valid
  · exact Mesh.Rectangle125.valid
  · exact Mesh.Rectangle126.valid
  · exact Mesh.Rectangle127.valid
  · exact Mesh.Rectangle128.valid
  · exact Mesh.Rectangle129.valid
  · exact Mesh.Rectangle130.valid
  · exact Mesh.Rectangle131.valid
  · exact Mesh.Rectangle132.valid
  · exact Mesh.Rectangle133.valid
  · exact Mesh.Rectangle134.valid
  · exact Mesh.Rectangle135.valid
  · exact Mesh.Rectangle136.valid
  · exact Mesh.Rectangle137.valid
  · exact Mesh.Rectangle138.valid
  · exact Mesh.Rectangle139.valid
  · exact Mesh.Rectangle140.valid
  · exact Mesh.Rectangle141.valid
  · exact Mesh.Rectangle142.valid
  · exact Mesh.Rectangle143.valid
  · exact Mesh.Rectangle144.valid
  · exact Mesh.Rectangle145.valid
  · exact Mesh.Rectangle146.valid
  · exact Mesh.Rectangle147.valid
  · exact Mesh.Rectangle148.valid
  · exact Mesh.Rectangle149.valid
  · exact Mesh.Rectangle150.valid
  · exact Mesh.Rectangle151.valid
  · exact Mesh.Rectangle152.valid

/-- For every measured pair of lengths, including zero, and all
    offsets, the listed rows hold for the original double sum and fees. -/
theorem all_unordered {q : Input} (h : q ∈ unordered) : Valid q := by
  simp only [unordered,List.mem_append] at h
  rcases h with (a|b)|c
  · exact all_joint a
  · exact all_mass b
  · exact all_capped c

/-- The 153 raw rows in manuscript order, separated according to the
    corresponding placement rule. -/
theorem all_rows :
    unordered.length = 149 ∧ comparable.length = 4 ∧
    (∀ q ∈ unordered, Valid q) ∧ (∀ q ∈ comparable, OrderedValid q) :=
  ⟨by decide +kernel,by decide +kernel,fun _ h => all_unordered h,
    fun _ h => all_comparable h⟩

#print axioms Insertion.Tables.all_rows
end Insertion.Tables
