import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008674385867,[],[[326005657356700000,0,7,8],[14214218206640000,7,5,6],[168143334870500000,4,6,7],[35935540156000000000,5,4,7],[164549780854900000,4,7,8],[97782745417900000000,26,8,20,177],[9638206520000000,1,0],[9638206520000000,1,1],[9638206520000000,1,2],[9638206520000000,1,3],[9638206520000000,1,4],[9638206520000000,1,5],[9638206520000000,1,6],[9638206520000000,1,7],[9638206520000000,1,8]]⟩
def wire : List Int := (([9,1,-16683205715087,32,0,0,0,1964329294223,0,0,1,1,1,1963365473571,0,1,0,963820652,2,1,1,1963365473571,0,1,0,963820652,3,2,1,1962401652919,0,2,2,1927641304,1,1927641304,5,2,1,1962401652919,0,1,1,1927641304,7,3,1,1997373372423] ++ ([0,2,5,-104915158512,3,-104915158512,15,4,1,2591904533546,0,1,7,-2378124644492,23,4,1,2166739059708,0,1,7,-677462749140,31,5,1,2761270220831,0,2,23,-2972655805615,15,-846828436425,47,5,1,816224498704,0,1,15,8878400174210,63,6,1,985590185989,0,2,47,-1016194123710] ++ [31,10654080209052,79,5,1,2208520837068,0,1,15,1916918482390,95,6,1,2377886524353,0,2,79,-1016194123710,31,2300302178868,111,6,1,432840802226,0,2,79,10654080209052,47,2300302178868,127,7,1,602206489511,0,3,111,-1185559810995,95,12429760243894,63,2683685875346,151,5,1,1995445731120,0,1])) ++ (([23,856466642940,159,6,1,2589976892243,0,2,151,-3567186966738,31,1027759971528,191,7,1,814296857401,0,2,159,12429760243894,63,1199053300116,223,7,1,2206593195765,0,2,159,2683685875346,95,1199053300116,255,8,1,430913160923,0,3,223,14205440278736,191,3067069571824,127,1370346628704,271,5,1,2160991372623] ++ [0,1,15,5414622378182,287,6,1,2330357059908,0,2,271,-1016194123710,31,5845535539105,303,6,1,385311337781,0,2,271,10654080209052,47,5845535539105,319,7,1,554677025066,0,3,303,-1185559810995,287,12429760243894,63,6276448700028,335,6,1,1777607676145,0,2,271,2300302178868,79,5845535539105,351,7]) ++ ([1,1946973363430,0,3,335,-1185559810995,287,2683685875346,95,6276448700028,367,7,1,1927641303,0,3,335,12429760243894,303,2683685875346,111,6276448700028,383,8,1,171293328588,0,4,367,-1354925498280,351,14205440278736,319,3067069571824,127,6707361860951,415,7,1,2159063731320,0,2,287,1199053300116,159,3016392126461,447,8] ++ [1,383383696478,0,3,415,14205440278736,319,1370346628704,191,3447305287384,479,8,1,1775680034842,0,3,415,3067069571824,351,1370346628704,223,3447305287384,511,9,1,0,0,4,479,15981120313578,447,3450453268302,383,1541639957292,255,3878218448307])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511],32,511,-16683205715087,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1964329294223,0,12761559278046,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1963365473571,0,12760595457394,[(0, 963820652)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨2,1963365473571,0,12760595457394,[(0, 963820652)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1962401652919,0,12758667816090,[(2, 1927641304),(1, 1927641304)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1962401652919,0,12758667816090,[(1, 1927641304)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1997373372423,0,12863582974602,[(5, -104915158512),(3, -104915158512)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2591904533546,0,15241707619094,[(7, -2378124644492)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2166739059708,0,15613675355794,[(7, -677462749140)],[23,31,63,95,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,2761270220831,0,18586331161409,[(23, -2972655805615),(15, -846828436425)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,816224498704,0,6363307444884,[(15, 8878400174210)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,985590185989,0,7932250952357,[(47, -1016194123710),(31, 10654080209052)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2208520837068,0,14717085475068,[(15, 1916918482390)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2377886524353,0,17678325320905,[(79, -1016194123710),(31, 2300302178868)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,432840802226,0,4063005266016,[(79, 10654080209052),(47, 2300302178868)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,602206489511,0,5248565077011,[(111, -1185559810995),(95, 12429760243894),(63, 2683685875346)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,1995445731120,0,15760331832842,[(23, 856466642940)],[151,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2589976892243,0,19327518799580,[(151, -3567186966738),(31, 1027759971528)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,814296857401,0,6897758555686,[(159, 12429760243894),(63, 1199053300116)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2206593195765,0,18083658727043,[(159, 2683685875346),(95, 1199053300116)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,430913160923,0,3878218448307,[(223, 14205440278736),(191, 3067069571824),(127, 1370346628704)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2160991372623,0,13524480543410,[(15, 5414622378182)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,2330357059908,0,17038469773010,[(271, -1016194123710),(31, 5845535539105)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,385311337781,0,2870400334358,[(271, 10654080209052),(47, 5845535539105)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,554677025066,0,4608709529116,[(303, -1185559810995),(287, 12429760243894),(63, 6276448700028)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1777607676145,0,12616474702906,[(271, 2300302178868),(79, 5845535539105)],[335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1946973363430,0,15747080236028,[(335, -1185559810995),(287, 2683685875346),(95, 6276448700028)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1927641303,0,186714459012,[(335, 12429760243894),(303, 2683685875346),(111, 6276448700028)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,171293328588,0,1541639957292,[(367, -1354925498280),(351, 14205440278736),(319, 3067069571824),(127, 6707361860951)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2159063731320,0,17655893547038,[(287, 1199053300116),(159, 3016392126461)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,383383696478,0,3450453268302,[(415, 14205440278736),(319, 1370346628704),(191, 3447305287384)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1775680034842,0,15981120313578,[(415, 3067069571824),(351, 1370346628704),(223, 3447305287384)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 15981120313578),(447, 3450453268302),(383, 1541639957292),(255, 3878218448307)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 270, 415859543925870),(30, 60, -709131592205214),(29, 60, -145251575167794),(28, 18, -268309415709489),(27, 90, 4990468527108),(26, 18, -6541850323980),(25, 24, -287900959232043),(24, 6, -68547988601175),(23, 24, -83233397492535),(22, 6, -22602209435163),(21, 9, -130558155547233),(20, 3, -41246195033859),(19, 60, -272082875195730),(18, 18, -303068283818322),(17, 18, -144346501244826),(16, 9, -175690269001449),(15, 3, -49818676553529),(14, 24, -168461586531558),(13, 6, -43731021203250),(12, 9, -162322667396031),(11, 3, -51739306721235),(10, 9, -91315554139467),(9, 3, -30854861645775),(8, 6, -121336591376874),(7, 3, -52388076482349),(6, 3, -57490062168405),(5, 3, -50355688234929),(4, 1, -16680314253131),(3, 2, -33360628506262),(2, 1, -16682241894435),(1, 1, -16682241894435),(0, 1, -16683205715087)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,12,[]⟩,⟨15,10,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩]
def batchB008 : List Choice := [⟨47,23,[18]⟩,⟨63,5,[4]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,8,[6]⟩,⟨127,3,[2]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,4,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07708

namespace NOTTKernel.R07708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07708
