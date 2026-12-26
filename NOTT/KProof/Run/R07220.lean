import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036753789644,[],[[179001409060500000,4,6,7],[41049929546970000,7,7,8],[205249647734850000000,26,8,20,177],[40837544050000000,1,0],[40837544050000000,1,1],[40837544050000000,1,2],[40837544050000000,1,3],[40837544050000000,1,4],[40837544050000000,1,5],[40837544050000000,1,6],[40837544050000000,1,7],[40837544050000000,1,8]]⟩
def wire : List Int := (([9,1,-33644156846091,29,0,0,0,4141746744339,0,0,1,1,1,4137662989934,0,1,0,4083754405,2,1,1,4137662989934,0,1,0,4083754405,3,2,1,4133579235529,0,2,2,8167508810,1,8167508810,5,2,1,4133579235529,0,1,1,8167508810,7,3,1,4129495481124] ++ ([0,2,5,12251263215,3,12251263215,11,3,1,5149791480014,0,1,3,-3048636733455,15,4,1,5145707725609,0,2,11,16335017620,7,-4064848977940,21,3,1,4129495481124,0,1,5,12251263215,23,4,1,4255724752516,0,2,21,-504917085568,7,-504917085568,31,5,1,5271936997001,0,2] ++ [23,-5081061222425,15,-631146356960,47,5,1,5271936997001,0,1,15,-631146356960,63,6,1,5398166268393,0,2,47,-757375628352,31,-757375628352,87,5,1,2331313881710,0,1,23,9622054354030,95,6,1,3347526126195,0,2,87,-6097273466910,31,11546465224836,127,7,1,3473755397587,0,2,95,-883604899744])) ++ ([63,13470876095642,175,6,1,1802265353819,0,1,47,20818029859092,191,7,1,1928494625211,0,2,175,-883604899744,63,24287701502274,255,8,1,4083754405,0,2,191,15395286966448,127,27757373145456,267,4,1,5145707725609,0,1,11,16335017620,271,5,1,5141623971204,0,2,267,20418772025,15,20418772025] ++ ([287,6,1,5267853242596,0,2,271,-757375628352,31,24502526430,303,6,1,5267853242596,0,2,271,-757375628352,47,24502526430,319,7,1,5394082513988,0,3,303,-883604899744,287,-883604899744,63,28586280835,351,7,1,3343442371790,0,2,287,13470876095642,95,28586280835,383,8,1,3469671643182,0,3] ++ [351,-1009834171136,319,15395286966448,127,32670035240,431,7,1,1798181599414,0,2,303,24287701502274,175,28586280835,447,8,1,1924410870806,0,3,431,-1009834171136,319,27757373145456,191,32670035240,511,9,1,0,0,3,447,17319697837254,383,31227044788638,255,36753789645])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511],29,511,-33644156846091,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4141746744339,0,29954888363339,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4137662989934,0,29950804608934,[(0, 4083754405)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] [⟨2,4137662989934,0,29950804608934,[(0, 4083754405)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4133579235529,0,29942637100124,[(2, 8167508810),(1, 8167508810)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4133579235529,0,29942637100124,[(1, 8167508810)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4129495481124,0,29930385836909,[(5, 12251263215),(3, 12251263215)],[7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5149791480014,0,34751654376101,[(3, -3048636733455)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5145707725609,0,34735319358481,[(11, 16335017620),(7, -4064848977940)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4129495481124,0,29930385836909,[(5, 12251263215)],[21,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4255724752516,0,30435302922477,[(21, -504917085568),(7, -504917085568)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5271936997001,0,38456987260193,[(23, -5081061222425),(15, -631146356960)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5271936997001,0,35366465715441,[(15, -631146356960)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5398166268393,0,39719742258367,[(47, -757375628352),(31, -757375628352)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2331313881710,0,20813248568447,[(23, 9622054354030)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3347526126195,0,26910522035357,[(87, -6097273466910),(31, 11546465224836)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3473755397587,0,27794126935101,[(95, -883604899744),(63, 13470876095642)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,1802265353819,0,14548435856349,[(47, 20818029859092)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1928494625211,0,15432040756093,[(175, -883604899744),(63, 24287701502274)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4083754405,0,36753789645,[(191, 15395286966448),(127, 27757373145456)],[255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,5145707725609,0,39860608312065,[(11, 16335017620)],[267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5141623971204,0,39840189540040,[(267, 20418772025),(15, 20418772025)],[271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5267853242596,0,43688086713144,[(271, -757375628352),(31, 24502526430)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5267853242596,0,40597565168392,[(271, -757375628352),(47, 24502526430)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5394082513988,0,45077070982710,[(303, -883604899744),(287, -883604899744),(63, 28586280835)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,3343442371790,0,30217210617502,[(287, 13470876095642),(95, 28586280835)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3469671643182,0,31227044788638,[(351, -1009834171136),(319, 15395286966448),(127, 32670035240)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,1798181599414,0,16309863666118,[(303, 24287701502274),(175, 28586280835)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1924410870806,0,17319697837254,[(431, -1009834171136),(319, 27757373145456),(191, 32670035240)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 17319697837254),(383, 31227044788638),(255, 36753789645)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(28, 222, 880797859944280),(27, 78, -1031346641680810),(26, 17, -248136338272913),(25, 98, -2512116846226866),(24, 29, -759944223783133),(23, 42, -1636134712973254),(22, 12, -454284180724811),(21, 16, -611008701129707),(20, 7, -259567407683472),(19, 2, -73328414597422),(18, 46, 11383852935950),(17, 19, -296338812304043),(16, 5, -85447506979565),(15, 27, -734236862049831),(14, 13, -364841161834553),(13, 4, -98010068204796),(12, 14, -546501101857594),(11, 5, -189537656275025),(10, 9, -346360186785641),(9, 4, -136498285620916),(8, 1, -33619654319661),(7, 5, -186381924490225),(6, 2, -73361084632662),(5, 3, -100858962958983),(4, 1, -33631905582876),(3, 2, -67263811165752),(2, 1, -33640073091686),(1, 1, -33640073091686),(0, 1, -33644156846091)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,5,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07220

namespace NOTTKernel.R07220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07220
