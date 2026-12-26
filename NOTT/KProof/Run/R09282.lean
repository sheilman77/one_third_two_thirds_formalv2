import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,23,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006930297800,[],[[31235531995150000,7,5,6],[343359415206000000,4,6,7],[34428526484240000000,32,8,100,997,9970,5],[7700330890000000,1,0],[7700330890000000,1,1],[7700330890000000,1,2],[7700330890000000,1,3],[7700330890000000,1,4],[7700330890000000,1,5],[7700330890000000,1,6],[7700330890000000,1,7],[7700330890000000,1,8]]⟩
def wire : List Int := (([9,7,-31993381094655,23,0,0,0,3449782946222,0,0,1,1,0,3449012913133,0,1,0,770033089,2,1,0,3449012913133,0,1,0,770033089,3,2,1,3448242880044,0,2,2,1540066178,1,1540066178,5,2,1,3448242880044,0,1,1,1540066178,7,3,1,3447472846955] ++ [0,2,5,2310099267,3,2310099267,11,3,1,3447472846955,0,1,3,2310099267,15,4,1,4473027615876,0,2,11,-4102219075684,7,-4102219075684,21,3,1,3447472846955,0,1,5,2310099267,23,4,1,3696668468136,0,2,21,-996782484724,7,-996782484724,31,5,1,4722223237057,0,2]) ++ ([23,-5127773844605,15,-1245978105905,47,5,1,572345235533,0,1,15,19503411901715,63,6,1,821540856714,0,2,47,-1495173727086,31,23404094282058,79,5,1,3912250975973,0,1,15,2803883199515,95,6,1,4161446597154,0,2,79,-1495173727086,31,3364659839418,111,6,1,11568595630,0,2,79,23404094282058] ++ ([47,3364659839418,127,7,1,260764216811,0,3,111,-1744369348267,95,27304776662401,63,3925436479321,151,5,1,6879526932838,0,1,23,-15914292323510,159,6,1,7905081701759,0,2,151,-6153328613526,31,-19097150788212,191,7,1,4004399321416,0,2,159,27304776662401,63,-22280009252914,223,7,1,7344305061856,0,2] ++ [159,3925436479321,95,-22280009252914,255,8,1,3443622681513,0,3,223,31205459042744,191,4486213119224,127,-25462867717616,511,9,1,0,0,1,255,30992604133617])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,511],23,511,-31993381094655,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3449782946222,0,22555839931717,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] [⟨1,3449012913133,0,22555069898628,[(0, 770033089)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,3449012913133,0,22555069898628,[(0, 770033089)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,3448242880044,0,22553529832450,[(2, 1540066178),(1, 1540066178)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3448242880044,0,22553529832450,[(1, 1540066178)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3447472846955,0,22551219733183,[(5, 2310099267),(3, 2310099267)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3447472846955,0,22551219733183,[(3, 2310099267)],[11,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4473027615876,0,26653438808867,[(11, -4102219075684),(7, -4102219075684)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3447472846955,0,26734710848051,[(5, 2310099267)],[21,23,31,63,95,127,151,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3696668468136,0,27731493332775,[(21, -996782484724),(7, -996782484724)],[23,31,63,95,127,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4722223237057,0,32859267177380,[(23, -5127773844605),(15, -1245978105905)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,572345235533,0,7150026907152,[(15, 19503411901715)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,821540856714,0,9455172895322,[(47, -1495173727086),(31, 23404094282058)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3912250975973,0,27189461349792,[(15, 2803883199515)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4161446597154,0,32834513078402,[(79, -1495173727086),(31, 3364659839418)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,11568595630,0,3785367067734,[(79, 23404094282058),(47, 3364659839418)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,260764216811,0,5529736416001,[(111, -1744369348267),(95, 27304776662401),(63, 3925436479321)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6879526932838,0,56630265301716,[(23, -15914292323510)],[151,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,7905081701759,0,62783593915242,[(151, -6153328613526),(31, -19097150788212)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4004399321416,0,35478817252841,[(159, 27304776662401),(63, -22280009252914)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,7344305061856,0,62198063176361,[(159, 3925436479321),(95, -22280009252914)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,3443622681513,0,30992604133617,[(223, 31205459042744),(191, 4486213119224),(127, -25462867717616)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨22,0,0,0,[(255, 30992604133617)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255]⟩
def initial : Sparse.Cells := [(22, 92, 67993070802288),(21, 92, -2783326509490476),(20, 27, -1474882002197873),(19, 27, -907098026323073),(18, 13, -731225073655782),(17, 4, -195599342817420),(16, 38, -397432656073258),(15, 10, -115529553604520),(14, 14, -482767473232468),(13, 5, -166435483861450),(12, 14, -218914919737708),(11, 5, -82937840350450),(10, 9, -339138059290350),(9, 4, -131942173523380),(8, 1, -31988760896121),(7, 5, -180454899859025),(6, 2, -63977521792242),(5, 3, -95966282688363),(4, 1, -31991070995388),(3, 2, -63982141990776),(2, 1, -31992611061566),(1, 1, -31992611061566),(0, 1, -31993381094655)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,53,[]⟩]
def batchB001 : List Choice := [⟨5,45,[]⟩,⟨7,35,[]⟩]
def batchB003 : List Choice := [⟨11,32,[]⟩,⟨15,26,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09282

namespace NOTTKernel.R09282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,23,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09282
