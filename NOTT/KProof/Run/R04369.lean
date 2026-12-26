import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018169950144,[],[[28338335075670000,7,4,5],[344621009538700000,4,5,6],[263521371835000000000,5,3,6],[31849599673200000000,1,7],[273746301659000000000,5,6,7],[22712437680000000,1,0],[22712437680000000,1,1],[22712437680000000,1,2],[22712437680000000,1,3],[22712437680000000,1,4],[22712437680000000,1,5],[22712437680000000,1,6]]⟩
def wire : List Int := (([8,2,-27612119631167,28,0,0,0,3200858673694,0,0,1,1,0,3462108801761,0,1,0,-261250128067,2,1,1,3198587429926,0,1,0,2271243768,3,2,1,4415070971243,0,2,2,-2432967082634,1,-1905924338964,5,2,1,3459837557993,0,1,1,4542487536,7,3,1,4412799727475] ++ ([0,2,5,-2858886508446,3,6813731304,9,2,1,2932794814323,0,1,1,1058627974876,11,3,1,3885756983805,0,2,9,-2858886508446,3,1587941962314,13,3,1,3455153967159,0,2,9,-1567077458508,5,14050772502,15,4,1,4408116136641,0,3,13,-3811848677928,11,-2089436611344,7,18734363336,23,4] ++ [1,872345657835,0,1,7,14161816278560,31,5,1,867662067001,0,2,23,23417954170,15,17702270348200,35,3,1,3549539044711,0,1,3,2596595779596,39,4,1,3547267800943,0,2,35,9084975072,7,3462127706128,43,4,1,3020225057273,0,2,35,2117255949752,11,3462127706128,47,5,1,3542584210109])) ++ ([0,3,43,-2611795764180,39,23417954170,15,4327659632660,55,5,1,6813731303,0,2,39,17702270348200,23,4327659632660,63,6,1,2130140469,0,3,55,28101545004,47,21242724417840,31,5193191559192,77,4,1,6364237492351,0,1,13,-11636334100768,79,5,1,7317199661833,0,2,77,-4764810847410,15,-14545417625960] ++ ([95,6,1,3776745592193,0,2,79,21242724417840,31,-17454501151152,111,6,1,6451667735301,0,2,79,5193191559192,47,-17454501151152,127,7,1,2911213665661,0,3,111,24783178487480,95,6058723485724,63,-20363584676344,205,5,1,3453023826690,0,1,77,14556068328305,207,6,1,4405985996172,0,2,205,-5717773016892] ++ [79,17467281993966,223,7,1,865531926532,0,2,207,24783178487480,95,20378495659627,239,7,1,3540454069640,0,2,207,6058723485724,111,20378495659627,255,8,1,0,0,3,239,28323632557120,223,6924255412256,127,23289709325288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255],28,255,-27612119631167,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3200858673694,0,18328107956191,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3462108801761,0,18589358084258,[(0, -261250128067)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] [⟨2,3198587429926,0,19017548753838,[(0, 2271243768)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4415070971243,0,21450515836472,[(2, -2432967082634),(1, -1905924338964)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3459837557993,0,18584815596722,[(1, 4542487536)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4412799727475,0,21443702105168,[(5, -2858886508446),(3, 6813731304)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2932794814323,0,20442660419900,[(1, 1058627974876)],[9,11,13,15,31,43,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3885756983805,0,23732149944992,[(9, -2858886508446),(3, 1587941962314)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3455153967159,0,22009737878408,[(9, -1567077458508),(5, 14050772502)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4408116136641,0,25821586556336,[(13, -3811848677928),(11, -2089436611344),(7, 18734363336)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,872345657835,0,7281885826608,[(7, 14161816278560)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,867662067001,0,8119316208136,[(23, 23417954170),(15, 17702270348200)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3549539044711,0,20665581517220,[(3, 2596595779596)],[35,39,43,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3547267800943,0,20656496542148,[(35, 9084975072),(7, 3462127706128)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3020225057273,0,21557053302604,[(35, 2117255949752),(11, 3462127706128)],[43,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3542584210109,0,24168849066784,[(43, -2611795764180),(39, 23417954170),(15, 4327659632660)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6813731303,0,2954226193948,[(39, 17702270348200),(23, 4327659632660)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2130140469,0,2926124648944,[(55, 28101545004),(47, 21242724417840),(31, 5193191559192)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,6364237492351,0,40545729211149,[(13, -11636334100768)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7317199661833,0,48545475489723,[(77, -4764810847410),(15, -14545417625960)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3776745592193,0,27302751071883,[(79, 21242724417840),(31, -17454501151152)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6451667735301,0,48072887812768,[(79, 5193191559192),(47, -17454501151152)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2911213665661,0,23289709325288,[(111, 24783178487480),(95, 6058723485724),(63, -20363584676344)],[127,255]⟩])) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨23,3453023826690,0,25989660882844,[(77, 14556068328305)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4405985996172,0,31707433899736,[(205, -5717773016892),(79, 17467281993966)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,865531926532,0,6924255412256,[(207, 24783178487480),(95, 20378495659627)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3540454069640,0,28323632557120,[(207, 6058723485724),(111, 20378495659627)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 28323632557120),(223, 6924255412256),(127, 23289709325288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(27, 159, 268290033215853),(26, 40, -897105250238834),(25, 33, -199337703849978),(24, 12, -339490529691326),(23, 2, -50397127286988),(22, 86, -1999627745559351),(21, 28, -1200917280845752),(20, 21, -585193724860579),(19, 10, -452330676310214),(18, 2, -79509263943598),(17, 37, -281226297677936),(16, 8, -81316977237385),(15, 18, -486337499406722),(14, 5, -126327876927558),(13, 5, -134760560826278),(12, 2, -54628918009039),(11, 11, -153290780066093),(10, 3, -48050747050087),(9, 8, -246928449664116),(8, 2, -56236595742062),(7, 3, -86319853936407),(6, 1, -26814741784358),(5, 3, -90536195885767),(4, 1, -27868827271698),(3, 2, -59822109568231),(2, 1, -27609848387399),(1, 1, -27873369759234),(0, 1, -27612119631167)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,28,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R04369

namespace NOTTKernel.R04369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04369
