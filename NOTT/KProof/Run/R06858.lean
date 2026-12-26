import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024843041328,[],[[43621190820970000,7,4,5],[281894045895150000000,25,7,20,173],[31053801660000000,1,0],[31053801660000000,1,1],[31053801660000000,1,2],[31053801660000000,1,3],[31053801660000000,1,4],[31053801660000000,1,5],[31053801660000000,1,6],[31053801660000000,1,7]]⟩
def wire : List Int := (([8,1,-47460010199868,24,0,0,0,5662723959230,0,0,1,1,1,5659618579064,0,1,0,3105380166,2,1,1,5659618579064,0,1,0,3105380166,3,2,1,5656513198898,0,2,2,6210760332,1,6210760332,5,2,1,6740717896754,0,1,1,-2162198635380,7,3,1,6737612516588] ++ [0,2,5,9316140498,3,-3243297953070,11,3,1,5653407818732,0,1,3,9316140498,15,4,1,6734507136422,0,2,11,-4324397270760,7,12421520664,21,3,1,1291288736636,0,1,5,16348287480354,23,4,1,1288183356470,0,2,21,12421520664,7,21797716640472,31,5,1,1285077976304,0,2]) ++ ([23,15526900830,15,27247145800590,37,3,1,11099731598685,0,1,5,-13077041105793,39,4,1,11096626218519,0,2,37,12421520664,7,-17436054807724,47,5,1,11093520838353,0,2,39,15526900830,15,-21795068509655,53,4,1,5650302438567,0,2,37,21797716640472,21,-17436054807724,55,5,1,5647197058401,0,3] ++ ([53,15526900830,39,27247145800590,23,-21795068509655,63,6,1,5644091678235,0,3,55,18632280996,47,32696574960708,31,-26154082211586,75,4,1,5650302438566,0,1,11,12421520664,79,5,1,6731401756256,0,2,75,-5405496588450,15,15526900830,95,6,1,1281972596138,0,2,79,32696574960708,31,18632280996,111,6] ++ [1,11090415458187,0,2,79,-26154082211586,47,18632280996,127,7,1,5640986298069,0,3,111,38146004120826,95,-30513095913517,63,21737661162,239,7,1,5449429160118,0,1,111,39486904086483,255,8,1,0,0,2,239,43595433280944,127,45127890384552])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255],24,255,-47460010199868,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5662723959230,0,28850569398665,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255]⟩] [⟨1,5659618579064,0,28847464018499,[(0, 3105380166)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5659618579064,0,33209583100595,[(0, 3105380166)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5656513198898,0,33203372340263,[(2, 6210760332),(1, 6210760332)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6740717896754,0,31009662653879,[(1, -2162198635380)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6737612516588,0,36446670293333,[(5, 9316140498),(3, -3243297953070)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5653407818732,0,37556175281861,[(3, 9316140498)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6734507136422,0,41880572552621,[(11, -4324397270760),(7, 12421520664)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1291288736636,0,14661375173525,[(5, 16348287480354)],[21,23,31,53,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1288183356470,0,14648953652861,[(21, 12421520664),(7, 21797716640472)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1285077976304,0,14633426752031,[(23, 15526900830),(15, 27247145800590)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,11099731598685,0,66981503868012,[(5, -13077041105793)],[37,39,47,53,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,11096626218519,0,72415406127300,[(37, 12421520664),(7, -17436054807724)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,11093520838353,0,77846203006422,[(39, 15526900830),(15, -21795068509655)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5650302438567,0,45183787227540,[(37, 21797716640472),(21, -17436054807724)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5647197058401,0,45168260326710,[(53, 15526900830),(39, 27247145800590),(23, -21795068509655)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5644091678235,0,45149628045714,[(55, 18632280996),(47, 32696574960708),(31, -26154082211586)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,5650302438566,0,41905872843293,[(11, 12421520664)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6731401756256,0,47311369431743,[(75, -5405496588450),(15, 15526900830)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1281972596138,0,14614794471035,[(79, 32696574960708),(31, 18632280996)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,11090415458187,0,83082337367427,[(79, -26154082211586),(47, 18632280996)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,5640986298069,0,45127890384552,[(111, 38146004120826),(95, -30513095913517),(63, 21737661162)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,5449429160118,0,43595433280944,[(111, 39486904086483)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 43595433280944),(127, 45127890384552)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 76, 184848787834244),(22, 16, -540598699098850),(21, 60, -2679752868635130),(20, 16, -1172389164482578),(19, 16, -368096849794560),(18, 7, -360083328625902),(17, 2, -94857912796416),(16, 28, -1262002040187472),(15, 10, -454618610412414),(14, 2, -91605298702855),(13, 9, -629394950904538),(12, 4, -265989658802847),(11, 1, -62696144560875),(10, 9, -237057236422578),(9, 4, -118863015872112),(8, 1, -33270815974728),(7, 5, -254492057156736),(6, 2, -94882755837744),(5, 3, -150997771339464),(4, 1, -49619103455082),(3, 2, -94901388118740),(2, 1, -47456904819702),(1, 1, -47456904819702),(0, 1, -47460010199868)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,22,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,38,[]⟩,⟨7,11,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩,⟨21,27,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R06858

namespace NOTTKernel.R06858
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06858
