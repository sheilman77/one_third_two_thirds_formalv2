import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011308926843,[],[[259730029240600000,0,6,7],[22626406531780000,7,5,6],[257002952720800000,4,6,7],[94448585125000000000,5,4,7],[24755809420830000000,32,8,100,953,9530,5],[12565474270000000,1,0],[12565474270000000,1,1],[12565474270000000,1,2],[12565474270000000,1,3],[12565474270000000,1,4],[12565474270000000,1,5],[12565474270000000,1,6],[12565474270000000,1,7],[12565474270000000,1,8]]⟩
def wire : List Int := (([9,7,-22777647053623,23,0,0,0,2486889868923,0,0,1,1,0,2485633321496,0,1,0,1256547427,2,1,0,2485633321496,0,1,0,1256547427,3,2,1,2484376774069,0,2,2,2513094854,1,2513094854,5,2,1,2578825359194,0,1,1,-186384075396,7,3,1,2577568811767] ++ [0,2,5,3769642281,3,-279576113094,11,3,1,2483120226642,0,1,3,3769642281,15,4,1,3325789748269,0,2,11,-3370678086508,7,-2992883746008,21,3,1,2388671641517,0,1,5,570461153031,23,4,1,2387415094090,0,2,21,5026189708,7,760614870708,31,5,1,3322734180173,0,2]) ++ ([23,-4676595430415,15,15277840480,47,5,1,499513213317,0,1,15,14131382674760,63,6,1,496457645221,0,2,47,18333408576,31,16957659209712,79,5,1,2830046177232,0,1,15,2478717855185,95,6,1,2826990609136,0,2,79,18333408576,31,2974461426222,111,6,1,3769642280,0,2,79,16957659209712] ++ ([47,2974461426222,127,7,1,714074184,0,3,111,21388976672,95,19783935744664,63,3470204997259,159,6,1,5798857595499,0,1,31,-12259440199550,191,7,1,2972581060547,0,2,159,19783935744664,63,-14735563614876,223,7,1,5303114024462,0,2,159,3470204997259,95,-17332863907282,255,8,1,2476837489510,0,3] ++ [223,22610212279616,191,3965948568296,127,-19808987322608,447,8,1,495743571037,0,1,191,19814699916080,511,9,1,0,0,2,447,4461692139333,255,22291537405590])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,447,511],23,511,-22777647053623,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2486889868923,0,16246644358690,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨1,2485633321496,0,16245387811263,[(0, 1256547427)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2485633321496,0,16245387811263,[(0, 1256547427)],[2,3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2484376774069,0,16242874716409,[(2, 2513094854),(1, 2513094854)],[3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2578825359194,0,16620669056909,[(1, -186384075396)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2577568811767,0,16616899414628,[(5, 3769642281),(3, -279576113094)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2483120226642,0,16239105074128,[(3, 3769642281)],[11,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3325789748269,0,19609783160636,[(11, -3370678086508),(7, -2992883746008)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2388671641517,0,18238845049246,[(5, 570461153031)],[21,23,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2387415094090,0,18233818859538,[(21, 5026189708),(7, 760614870708)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3322734180173,0,22910414289953,[(23, -4676595430415),(15, 15277840480)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,499513213317,0,5478400485876,[(15, 14131382674760)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,496457645221,0,5952755080241,[(47, 18333408576),(31, 16957659209712)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2830046177232,0,19461598269366,[(15, 2478717855185)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2826990609136,0,22266485827646,[(79, 18333408576),(31, 2974461426222)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3769642280,0,2503939059654,[(79, 16957659209712),(47, 2974461426222)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,714074184,0,2482550082982,[(111, 21388976672),(95, 19783935744664),(63, 3470204997259)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5798857595499,0,44060327800077,[(31, -12259440199550)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,2972581060547,0,24276392055413,[(159, 19783935744664),(63, -14735563614876)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5303114024462,0,44901749685206,[(159, 3470204997259),(95, -17332863907282)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,2476837489510,0,22291537405590,[(223, 22610212279616),(191, 3965948568296),(127, -19808987322608)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨21,495743571037,0,4461692139333,[(191, 19814699916080)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 4461692139333),(255, 22291537405590)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(22, 107, 130231790731244),(21, 23, -66052918408689),(20, 84, -1778823352134286),(19, 23, -889088901448143),(18, 23, -521791016478529),(17, 9, -348462443867467),(16, 38, -226453615450486),(15, 10, -77941164045295),(14, 14, -329198207854059),(13, 5, -117932545661420),(12, 14, -145086103704774),(11, 5, -59669221563545),(10, 9, -238127482071517),(9, 4, -89171354614912),(8, 1, -22392313428561),(7, 5, -130326134937345),(6, 2, -45540215538122),(5, 3, -69065911988183),(4, 1, -22962774581592),(3, 2, -45547754822684),(2, 1, -22776390506196),(1, 1, -22776390506196),(0, 1, -22777647053623)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,59,[]⟩]
def batchB001 : List Choice := [⟨5,49,[]⟩,⟨7,39,[]⟩]
def batchB003 : List Choice := [⟨11,38,[]⟩,⟨15,30,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09298

namespace NOTTKernel.R09298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09298
