import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005454324377,[],[[419953165834800000,0,6,7],[18459643887020000,7,0,1],[47736817162800000,2,5,6],[11538032209930000,7,6,7],[92298219435100000000,25,7,20,173],[6817905470000000,1,0],[6817905470000000,1,1],[6817905470000000,1,2],[6817905470000000,1,3],[6817905470000000,1,4],[6817905470000000,1,5],[6817905470000000,1,6],[6817905470000000,1,7]]⟩
def wire : List Int := (([8,1,-15526662726865,27,0,0,0,2310233161888,0,0,1,1,1,4772533828,0,1,0,2305460628060,2,1,1,4155515760043,0,1,0,-1845282598155,3,2,1,2136832922561,0,2,2,4037365674964,1,-4264120777466,5,2,1,4090743281,0,1,1,1363581094,7,3,1,2136151132014] ++ ([0,2,5,-6396181166199,3,2045371641,11,3,1,2136151132014,0,1,3,2045371641,15,4,1,2135469341467,0,2,11,2727162188,7,2727162188,21,3,1,3408952734,0,1,5,2045371641,23,4,1,2135469341467,0,2,21,-8528241554932,7,2727162188,31,5,1,2134787550920,0,2] ++ [23,3408952735,15,3408952735,43,4,1,1180732998211,0,1,11,3821672535212,47,5,1,1180051207664,0,2,43,3408952735,15,4777090669015,63,6,1,1179369417117,0,2,47,4090743282,31,5732508802818,95,6,1,1648261092059,0,1,31,2919158753166,127,7,1,692842958256,0,2,95,6687926936621])) ++ ([63,3405685212027,131,3,1,1443989964305,0,1,3,6278060533116,135,4,1,1443308173758,0,2,131,2727162188,7,6970903491372,139,4,1,1443308173758,0,2,131,2727162188,11,6970903491372,143,5,1,1442626383211,0,3,139,3408952735,135,3408952735,15,7663746449628,151,5,1,1442626383211,0,2] ++ ([135,3408952735,23,7663746449628,159,6,1,1441944592664,0,3,151,4090743282,143,4090743282,31,8356589407884,171,5,1,487890039955,0,2,139,4777090669015,43,7663746449628,175,6,1,487208249408,0,3,171,4090743282,143,5732508802818,47,8356589407884,191,7,1,486526458861,0,3,175,4772533829,159,6687926936621] ++ [63,9049432366140,223,7,1,955418133803,0,2,159,3405685212027,95,4849900707792,255,8,1,0,0,3,223,7643345070424,191,3892211670888,127,5542743666048])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255],27,255,-15526662726865,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2310233161888,0,8464974659491,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] (HAppend.hAppend [⟨1,4772533828,0,6159514031431,[(0, 2305460628060)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] [⟨2,4155515760043,0,16817012155909,[(0, -1845282598155)],[2,3,7,11,15,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,2136832922561,0,12779646480945,[(2, 4037365674964),(1, -4264120777466)],[3,7,11,15,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4090743281,0,6158150450337,[(1, 1363581094)],[5,7,15,21,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2136151132014,0,13732337452560,[(5, -6396181166199),(3, 2045371641)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2136151132014,0,12777601109304,[(3, 2045371641)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2135469341467,0,13729610290372,[(11, 2727162188),(7, 2727162188)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3408952734,0,6156105078696,[(5, 2045371641)],[21,23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2135469341467,0,14684346633628,[(21, -8528241554932),(7, 2727162188)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2134787550920,0,14680937680893,[(23, 3408952735),(15, 3408952735)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,1180732998211,0,8955928574092,[(11, 3821672535212)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1180051207664,0,8952519621357,[(43, 3408952735),(15, 4777090669015)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1179369417117,0,8948428878075,[(47, 4090743282),(31, 5732508802818)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1648261092059,0,12230670602669,[(31, 2919158753166)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,692842958256,0,5542743666048,[(95, 6687926936621),(63, 3405685212027)],[127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,1443989964305,0,8680892779202,[(3, 6278060533116)],[131,135,139,143,151,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1443308173758,0,9632901960270,[(131, 2727162188),(7, 6970903491372)],[135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1443308173758,0,8678165617014,[(131, 2727162188),(11, 6970903491372)],[139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,1442626383211,0,9629493007535,[(139, 3408952735),(135, 3408952735),(15, 7663746449628)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1442626383211,0,10584229350791,[(135, 3408952735),(23, 7663746449628)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1441944592664,0,10580138607509,[(151, 4090743282),(143, 4090743282),(31, 8356589407884)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,487890039955,0,3901074947999,[(139, 4777090669015),(43, 7663746449628)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,487208249408,0,3896984204717,[(171, 4090743282),(143, 5732508802818),(47, 8356589407884)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,486526458861,0,3892211670888,[(175, 4772533829),(159, 6687926936621),(63, 9049432366140)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,955418133803,0,7643345070424,[(159, 3405685212027),(95, 4849900707792)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 7643345070424),(191, 3892211670888),(127, 5542743666048)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223]⟩
def initial : Sparse.Cells := [(26, 141, 73695305986630),(25, 41, -267608646320395),(24, 75, -207873385584198),(23, 27, -91401727101012),(22, 6, -23868943073325),(21, 32, -293139096708043),(20, 9, -89275102247764),(19, 14, -125794374680883),(18, 4, -35132331936020),(17, 5, -47777448128558),(16, 2, -18263781460095),(15, 25, -194684276963961),(14, 9, -127100582767344),(13, 16, -182266000018638),(12, 7, -80514202901136),(11, 2, -23172466712621),(10, 9, -153373011545838),(9, 4, -72169684681393),(8, 1, -13217793146070),(7, 5, -81234007439060),(6, 2, -30815811783045),(5, 3, -50431831466955),(4, 1, -13219838517711),(3, 2, -30819902526327),(2, 1, -17371945325020),(1, 1, -13221202098805),(0, 1, -15526662726865)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[29]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,15,[14]⟩,⟨7,8,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨15,7,[6]⟩,⟨21,7,[6]⟩,⟨23,6,[5]⟩,⟨31,5,[4]⟩,⟨43,6,[4,5]⟩,⟨47,5,[3,4]⟩,⟨63,4,[2,3]⟩,⟨95,3,[2]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R07048

namespace NOTTKernel.R07048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07048
