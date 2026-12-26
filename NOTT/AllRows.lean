module

public import NOTT.JointRows
public import NOTT.ComparableRows
public import NOTT.Rectangle033
public import NOTT.Rectangle034
public import NOTT.Rectangle035
public import NOTT.Rectangle036
public import NOTT.Rectangle037
public import NOTT.Rectangle038
public import NOTT.Rectangle039
public import NOTT.Rectangle040
public import NOTT.Rectangle041
public import NOTT.Rectangle042
public import NOTT.Rectangle043
public import NOTT.Rectangle044
public import NOTT.Rectangle045
public import NOTT.Rectangle046
public import NOTT.Rectangle047
public import NOTT.Rectangle048
public import NOTT.Rectangle049
public import NOTT.Rectangle050
public import NOTT.Rectangle051
public import NOTT.Rectangle052
public import NOTT.Rectangle053
public import NOTT.Rectangle054
public import NOTT.Rectangle055
public import NOTT.Rectangle056
public import NOTT.Rectangle057
public import NOTT.Rectangle058
public import NOTT.Rectangle059
public import NOTT.Rectangle060
public import NOTT.Rectangle061
public import NOTT.Rectangle062
public import NOTT.Rectangle063
public import NOTT.Rectangle064
public import NOTT.Rectangle069
public import NOTT.Rectangle070
public import NOTT.Rectangle071
public import NOTT.Rectangle072
public import NOTT.Rectangle073
public import NOTT.Rectangle074
public import NOTT.Rectangle075
public import NOTT.Rectangle076
public import NOTT.Rectangle077
public import NOTT.Rectangle078
public import NOTT.Rectangle079
public import NOTT.Rectangle080
public import NOTT.Rectangle081
public import NOTT.Rectangle082
public import NOTT.Rectangle083
public import NOTT.Rectangle084
public import NOTT.Rectangle085
public import NOTT.Rectangle086
public import NOTT.Rectangle087
public import NOTT.Rectangle088
public import NOTT.Rectangle089
public import NOTT.Rectangle090
public import NOTT.Rectangle091
public import NOTT.Rectangle092
public import NOTT.Rectangle093
public import NOTT.Rectangle094
public import NOTT.Rectangle095
public import NOTT.Rectangle096
public import NOTT.Rectangle097
public import NOTT.Rectangle098
public import NOTT.Rectangle099
public import NOTT.Rectangle100
public import NOTT.Rectangle101
public import NOTT.Rectangle102
public import NOTT.Rectangle103
public import NOTT.Rectangle104
public import NOTT.Rectangle105
public import NOTT.Rectangle106
public import NOTT.Rectangle107
public import NOTT.Rectangle108
public import NOTT.Rectangle109
public import NOTT.Rectangle110
public import NOTT.Rectangle111
public import NOTT.Rectangle112
public import NOTT.Rectangle113
public import NOTT.Rectangle114
public import NOTT.Rectangle115
public import NOTT.Rectangle116
public import NOTT.Rectangle117
public import NOTT.Rectangle118
public import NOTT.Rectangle119
public import NOTT.Rectangle120
public import NOTT.Rectangle121
public import NOTT.Rectangle122
public import NOTT.Rectangle123
public import NOTT.Rectangle124
public import NOTT.Rectangle125
public import NOTT.Rectangle126
public import NOTT.Rectangle127
public import NOTT.Rectangle128
public import NOTT.Rectangle129
public import NOTT.Rectangle130
public import NOTT.Rectangle131
public import NOTT.Rectangle132
public import NOTT.Rectangle133
public import NOTT.Rectangle134
public import NOTT.Rectangle135
public import NOTT.Rectangle136
public import NOTT.Rectangle137
public import NOTT.Rectangle138
public import NOTT.Rectangle139
public import NOTT.Rectangle140
public import NOTT.Rectangle141
public import NOTT.Rectangle142
public import NOTT.Rectangle143
public import NOTT.Rectangle144
public import NOTT.Rectangle145
public import NOTT.Rectangle146
public import NOTT.Rectangle147
public import NOTT.Rectangle148
public import NOTT.Rectangle149
public import NOTT.Rectangle150
public import NOTT.Rectangle151
public import NOTT.Rectangle152

@[expose] public section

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
