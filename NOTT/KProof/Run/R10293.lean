import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032644973537,[],[[44827791237130000,7,5,6],[181177954359000000000,5,6,8],[51722087628650000,32,7,20000,171607,9245,3],[21508005846770000000,32,8,200,1849,9245,3],[36272192820000000,1,0],[36272192820000000,1,1],[36272192820000000,1,2],[36272192820000000,1,3],[36272192820000000,1,4],[36272192820000000,1,5],[36272192820000000,1,6],[36272192820000000,1,7],[36272192820000000,1,8]]⟩
def wire : List Int := (([9,7,-47358359279037,23,0,0,0,5368687895464,0,0,1,1,0,5365060676182,0,1,0,3627219282,2,1,0,5365060676182,0,1,0,3627219282,3,2,1,5361433456900,0,2,2,7254438564,1,7254438564,5,2,1,5361433456900,0,1,1,7254438564,7,3,1,5357806237618] ++ [0,2,5,10881657846,3,10881657846,15,4,1,6649551723894,0,1,7,-5166981945104,23,4,1,5354179018336,0,1,7,14508877128,31,5,1,6645924504612,0,2,23,-6458727431380,15,18136096410,47,5,1,1048950629701,0,1,15,28003005470965,63,6,1,1045323410419,0,2,47,21763315692]) ++ ([31,33603606565158,79,5,1,10766347719607,0,1,15,-20583979978565,95,6,1,10762720500325,0,2,79,21763315692,31,-24700775974278,111,6,1,5165746625414,0,2,79,33603606565158,47,-24700775974278,127,7,1,5162119406132,0,3,111,25390534974,95,39204207659351,63,-28817571969991,159,6,1,5607855532757,0,1] ++ ([31,6228413831130,191,7,1,7254438564,0,2,159,39204207659351,63,7266482802985,223,7,1,9724651528470,0,2,159,-28817571969991,95,7266482802985,255,8,1,4124050434277,0,3,223,44804808753544,191,-32934367965704,127,8304551774840,351,7,1,6638670066048,0,1,95,28868353039939,383,8,1,1038068971855,0,2] ++ [351,44804808753544,127,32992403474216,479,8,1,5600601094193,0,2,351,8304551774840,223,32992403474216,511,9,1,0,0,3,479,50405409847737,383,9342620746695,255,37116453908493])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511],23,511,-47358359279037,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5368687895464,0,34328118903019,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] [⟨1,5365060676182,0,34324491683737,[(0, 3627219282)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,5365060676182,0,34324491683737,[(0, 3627219282)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,5361433456900,0,34317237245173,[(2, 7254438564),(1, 7254438564)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5361433456900,0,34317237245173,[(1, 7254438564)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5357806237618,0,34306355587327,[(5, 10881657846),(3, 10881657846)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6649551723894,0,39473337532431,[(7, -5166981945104)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5354179018336,0,38593447879552,[(7, 14508877128)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6645924504612,0,45052175310932,[(23, -6458727431380),(15, 18136096410)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1048950629701,0,11470332061466,[(15, 28003005470965)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1045323410419,0,11448568745774,[(47, 21763315692),(31, 33603606565158)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,10766347719607,0,75964021321043,[(15, -20583979978565)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,10762720500325,0,81539231880262,[(79, 21763315692),(31, -24700775974278)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5165746625414,0,42360414755885,[(79, 33603606565158),(47, -24700775974278)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5162119406132,0,42335024220911,[(111, 25390534974),(95, 39204207659351),(63, -28817571969991)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5607855532757,0,43386293602140,[(31, 6228413831130)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,7254438564,0,4182085942789,[(159, 39204207659351),(63, 7266482802985)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9724651528470,0,81921262662037,[(159, -28817571969991),(95, 7266482802985)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4124050434277,0,37116453908493,[(223, 44804808753544),(191, -32934367965704),(127, 8304551774840)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨19,6638670066048,0,54147429500239,[(95, 28868353039939)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1038068971855,0,9342620746695,[(351, 44804808753544),(127, 32992403474216)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,5600601094193,0,50405409847737,[(351, 8304551774840),(223, 32992403474216)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 50405409847737),(383, 9342620746695),(255, 37116453908493)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(22, 111, 391440389663412),(21, 24, -931894794246042),(20, 33, -280562869324659),(19, 9, -426385631189091),(18, 54, -1918426778811132),(17, 15, -1075136181143751),(16, 15, -171418251782493),(15, 6, -281428286002128),(14, 24, -1049238200298648),(13, 6, -266055899200854),(12, 9, -686200808548542),(11, 3, -219262673661042),(10, 9, -190613556963336),(9, 3, -73501717312452),(8, 6, -318798768988908),(7, 3, -141966261258651),(6, 3, -157510733725347),(5, 3, -142009787890035),(4, 1, -47347477621191),(3, 2, -94694955242382),(2, 1, -47354732059755),(1, 1, -47354732059755),(0, 1, -47358359279037)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,18,[]⟩,⟨15,16,[]⟩]
def batchB004 : List Choice := [⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10293

namespace NOTTKernel.R10293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10293
