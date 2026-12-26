import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,91],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003774014960,[],[[254680289250800000,0,2,3],[632564163763100000,0,3,4],[57877589496700000,0,5,6],[2139953698280000,7,2,3],[3352559569360000000,1,7],[4717518700000000,1,0],[4717518700000000,1,1],[4717518700000000,1,2],[4717518700000000,1,3],[4717518700000000,1,4],[4717518700000000,1,5],[4717518700000000,1,6]]⟩
def wire : List Int := (([8,2,-6238275595487,24,0,0,0,338558220025,0,0,1,1,0,391275017326,0,1,0,-52716797301,2,1,1,338086468155,0,1,0,471751870,3,2,1,390803265456,0,2,2,-105433594602,1,943503740,5,2,1,123619346458,0,1,1,535311341736,7,3,1,123147594588] ++ [0,2,5,1415255610,3,802967012604,9,2,1,604798635284,0,1,1,2119755656592,11,3,1,604326883414,0,2,9,1415255610,3,1906232038634,13,3,1,337142964416,0,2,9,802967012604,5,-640570853874,15,4,1,336671212546,0,3,13,1887007480,11,1070622683472,7,-854094471832,19,3]) ++ ([1,390331513586,0,1,3,6327056893241,23,4,1,122675842718,0,2,19,1070622683472,7,6327528645111,27,4,1,603855131544,0,2,19,1692708420676,11,1887007480,31,5,1,336199460676,0,3,27,1338278354340,23,-1067618089790,15,2358759350,39,4,1,122675842718,0,1,7,1887007480,47,5] ++ ([1,336199460676,0,2,39,-1067618089790,15,2358759350,55,5,1,122204090848,0,2,39,6328000396981,23,2358759350,63,6,1,335727708806,0,3,55,-1281141707748,47,2830511220,31,2830511220,91,5,1,603383379674,0,1,27,581134654317,95,6,1,335727708806,0,2,91,1605934025208,31,581606406187] ++ [127,7,1,335255956936,0,2,95,3302263090,63,3302263090,219,6,1,268127422738,0,1,91,2011535741616,223,7,1,471751870,0,2,219,1873589696076,95,2346791698552,255,8,1,0,0,2,223,3774014960,127,2682047655488])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255],24,255,-6238275595487,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,338558220025,0,2106459147533,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩] [⟨1,391275017326,0,2159175944834,[(0, -52716797301)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩]) (HAppend.hAppend [⟨2,338086468155,0,2319982765490,[(0, 471751870)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩] (HAppend.hAppend [⟨3,390803265456,0,2425416360092,[(2, -105433594602),(1, 943503740)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,123619346458,0,1623864603098,[(1, 535311341736)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,123147594588,0,1622449347488,[(5, 1415255610),(3, 802967012604)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,604798635284,0,3495393209232,[(1, 2119755656592)],[9,11,13,15,27,31,47,63,91,95,127,219,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,604326883414,0,3761161872620,[(9, 1415255610),(3, 1906232038634)],[11,15,27,31,47,63,91,95,127,219,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,337142964416,0,2692426196628,[(9, 802967012604),(5, -640570853874)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,336671212546,0,2690539189148,[(13, 1887007480),(11, 1070622683472),(7, -854094471832)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,390331513586,0,2477189653652,[(3, 6327056893241)],[19,23,27,31,55,63,91,95,127,219,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,122675842718,0,1406566970180,[(19, 1070622683472),(7, 6327528645111)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,603855131544,0,4026458784138,[(19, 1692708420676),(11, 1887007480)],[27,31,63,91,95,127,219,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,336199460676,0,2688180429798,[(27, 1338278354340),(23, -1067618089790),(15, 2358759350)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,122675842718,0,1620562340008,[(7, 1887007480)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,336199460676,0,2688180429798,[(39, -1067618089790),(15, 2358759350)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,122204090848,0,1404208210830,[(39, 6328000396981),(23, 2358759350)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,335727708806,0,2685349918578,[(55, -1281141707748),(47, 2830511220),(31, 2830511220)],[63,127,255]⟩] (List.replicate 27 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,603383379674,0,3888899452652,[(27, 581134654317)],[91,95,127,219,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,335727708806,0,2350565713512,[(91, 1605934025208),(31, 581606406187)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,335255956936,0,2682047655488,[(95, 3302263090),(63, 3302263090)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 91 (default : Site)) (HAppend.hAppend [⟨21,268127422738,0,1877363711036,[(91, 2011535741616)],[219,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,471751870,0,3774014960,[(219, 1873589696076),(95, 2346791698552)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 3774014960),(127, 2682047655488)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,219,223]⟩
def initial : Sparse.Cells := [(23, 88, 60998089460930),(22, 28, 35827340267815),(21, 5, 3384613572087),(20, 60, -135857782555045),(19, 23, -30901430851348),(18, 5, -6673065135993),(17, 37, -105154487489097),(16, 8, 6582878576623),(15, 11, -58843366076355),(14, 3, -16775957075061),(13, 18, -42726951152761),(12, 5, -9578738407578),(11, 5, 4363040663991),(10, 2, 20827459215),(9, 8, -38883424806724),(8, 2, -9764521628518),(7, 3, -12990643730585),(6, 1, -4171236736196),(5, 3, -16781618097501),(4, 1, -5755681051052),(3, 2, -12633286327267),(2, 1, -6237803843617),(1, 1, -6290992392788),(0, 1, -6238275595487)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩]
def batchB002 : List Choice := [⟨5,80,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,25,[]⟩,⟨11,13,[]⟩,⟨13,16,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩]
def batchB009 : List Choice := [⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨219,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R02969

namespace NOTTKernel.R02969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,91],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02969
