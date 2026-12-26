import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046143620478,[],[[25531365466080000,7,6,7],[31524221082850000,7,7,8],[1142019236822000,13,5,7,8],[31524221082850000000,25,8,100,943],[51270689420000000,1,0],[51270689420000000,1,1],[51270689420000000,1,2],[51270689420000000,1,3],[51270689420000000,1,4],[51270689420000000,1,5],[51270689420000000,1,6],[51270689420000000,1,7],[51270689420000000,1,8]]⟩
def wire : List Int := (([9,1,-25248308550658,29,0,0,0,3198565728761,0,0,1,1,1,3193438659819,0,1,0,5127068942,2,1,1,3976973174834,0,1,0,-778407446073,3,2,1,3971846105892,0,2,2,10254137884,1,-1556814892146,5,2,1,3188311590877,0,1,1,10254137884,7,3,1,3966719036950] ++ ([0,2,5,-2335222338219,3,15381206826,15,4,1,3961591968008,0,1,7,20508275768,31,5,1,4591046987726,0,1,15,-3147275098590,47,5,1,2814445662244,0,1,15,5735731528820,63,6,1,3443900681962,0,2,47,-3776730118308,31,6882877834584,95,6,1,1398201283517,0,1,31,19157074225254] ++ [127,7,1,251054977753,0,2,95,8030024140348,63,22349919929463,159,6,1,4345119078915,0,1,31,1475567452866,191,7,1,3197972773151,0,2,159,8030024140348,63,1721495361677,223,7,1,1152273374706,0,2,159,22349919929463,95,1721495361677,255,8,1,5127068942,0,3,223,9177170446112,191,25542765633672])) ++ ([127,1967423270488,258,2,1,3971846105892,0,1,2,10254137884,259,3,1,3966719036950,0,2,258,15381206826,3,15381206826,263,4,1,3961591968008,0,2,259,20508275768,7,20508275768,271,5,1,3956464899066,0,2,263,25635344710,15,25635344710,287,6,1,4585919918784,0,2,271,-3776730118308] ++ ([31,30762413652,303,6,1,2809318593302,0,2,271,6882877834584,47,30762413652,319,7,1,3438773613020,0,3,303,-4406185138026,287,8030024140348,63,35889482594,351,7,1,1393074214575,0,2,287,22349919929463,95,35889482594,383,8,1,245927908811,0,3,351,9177170446112,319,25542765633672,127,41016551536,415,7] ++ [1,4339992009973,0,2,287,1721495361677,159,35889482594,447,8,1,3192845704209,0,3,415,9177170446112,319,1967423270488,191,41016551536,479,8,1,1147146305764,0,3,415,25542765633672,351,1967423270488,223,41016551536,511,9,1,0,0,4,479,10324316751876,447,28735611337881,383,2213351179299,255,46143620478])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,258,259,263,271,287,303,319,351,383,415,447,479,511],29,511,-25248308550658,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3198565728761,0,23754057302353,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,258,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3193438659819,0,23748930233411,[(0, 5127068942)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3976973174834,0,26099533778456,[(0, -778407446073)],[2,3,7,15,31,47,63,95,127,159,191,223,255,258,259,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3971846105892,0,26089279640572,[(2, 10254137884),(1, -1556814892146)],[3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3188311590877,0,23738676095527,[(1, 10254137884)],[5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3966719036950,0,26073898433746,[(5, -2335222338219),(3, 15381206826)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3961591968008,0,26053390157978,[(7, 20508275768)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4591046987726,0,29200665256568,[(15, -3147275098590)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2814445662244,0,20586756702121,[(15, 5735731528820)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3443900681962,0,24363486820429,[(47, -3776730118308),(31, 6882877834584)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1398201283517,0,10043591031314,[(31, 19157074225254)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,251054977753,0,2013566890966,[(95, 8030024140348),(63, 22349919929463)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4345119078915,0,31573233996053,[(31, 1475567452866)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3197972773151,0,25588909254150,[(159, 8030024140348),(63, 1721495361677)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1152273374706,0,9223314066590,[(159, 22349919929463),(95, 1721495361677)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,5127068942,0,46143620478,[(223, 9177170446112),(191, 25542765633672),(127, 1967423270488)],[255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨16,3971846105892,0,30025236263870,[(2, 10254137884)],[258,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨17,3966719036950,0,30009855057044,[(258, 15381206826),(3, 15381206826)],[259,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3961591968008,0,29989346781276,[(259, 20508275768),(7, 20508275768)],[263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3956464899066,0,29963711436566,[(263, 25635344710),(15, 25635344710)],[271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4585919918784,0,33740441554874,[(271, -3776730118308),(31, 30762413652)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2809318593302,0,23349931674945,[(271, 6882877834584),(47, 30762413652)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3438773613020,0,27756116812971,[(303, -4406185138026),(287, 8030024140348),(63, 35889482594)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1393074214575,0,11390521625411,[(287, 22349919929463),(95, 35889482594)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,245927908811,0,2213351179299,[(351, 9177170446112),(319, 25542765633672),(127, 41016551536)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4339992009973,0,35867082385548,[(287, 1721495361677),(159, 35889482594)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3192845704209,0,28735611337881,[(415, 9177170446112),(319, 1967423270488),(191, 41016551536)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1147146305764,0,10324316751876,[(415, 25542765633672),(351, 1967423270488),(223, 41016551536)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 10324316751876),(447, 28735611337881),(383, 2213351179299),(255, 46143620478)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,258,259,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(28, 168, 833183746138496),(27, 36, -186378444040060),(26, 54, -1127230401554436),(25, 15, -427253435505452),(24, 54, 57430552195560),(23, 15, -126667820374856),(22, 30, -702637141891168),(21, 12, -240126113224124),(20, 12, -362711604682382),(19, 9, -239079174888992),(18, 6, -159017572317578),(17, 3, -78786776471078),(16, 1, -26016461858847),(15, 24, 45335213650704),(14, 6, -45356121031368),(13, 9, -194389227927960),(12, 3, -85307443610976),(11, 9, -17574160204080),(10, 3, -32262923293812),(9, 6, -143500828908090),(8, 3, -63085126087344),(7, 3, -89734145969574),(6, 3, -80292320673804),(5, 3, -80353845501108),(4, 1, -25232927343832),(3, 2, -52816458232709),(2, 1, -26026715996731),(1, 1, -25243181481716),(0, 1, -25248308550658)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07925

namespace NOTTKernel.R07925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07925
