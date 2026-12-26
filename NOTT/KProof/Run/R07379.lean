import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005566603833,[],[[312325933488700000,0,3,4],[17698503727650000,7,0,1],[88492518638250000,2,3,4],[15671895468180000,7,5,6],[88492518638250000000,25,6,20,157],[7952291190000000,1,0],[7952291190000000,1,1],[7952291190000000,1,2],[7952291190000000,1,3],[7952291190000000,1,4],[7952291190000000,1,5],[7952291190000000,1,6]]⟩
def wire : List Int := (([7,1,-12350882590738,17,0,0,0,2215313286747,0,0,1,1,1,4771374713,0,1,0,2210541912034,2,1,1,3984368430393,0,1,0,-1769055143646,3,2,1,1773826518359,0,2,2,4421083824068,1,-3538110287292,5,2,1,393501107456,0,1,1,-777459465486,7,3,1,2162556251102] ++ [0,2,5,-5307165430938,3,-1166189198229,11,3,1,3180916475,0,1,3,5311936805652,15,4,1,391910649218,0,2,11,-1554918930972,7,7082582407536,23,4,1,3931611394748,0,1,7,-3952961239697,31,5,1,2160965792864,0,2,23,8853228009420,15,-8845275718230,63,6,1,203456055066,0,1]) ++ ([31,11745058426788,69,3,1,190045052390,0,1,5,610368165198,71,4,1,1959100196036,0,2,69,-7076220574584,7,813824220264,79,5,1,188454594152,0,2,71,8853228009420,15,1017280275330,87,5,1,3728155339682,0,2,71,-5722016383343,23,1017280275330,95,6,1,1957509737798,0,3,87,10623873611304] ++ [79,-10614330861876,31,1220736330396,127,7,1,0,0,2,95,13702568164586,63,1424192385462]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,69,71,79,87,95,127],17,127,-12350882590738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2215313286747,0,6534967077462,[],[0,1,2,3,5,7,11,15,23,31,63,69,71,79,87,95,127]⟩] (HAppend.hAppend [⟨1,4771374713,0,4324425165428,[(0, 2210541912034)],[1,3,5,7,11,15,23,31,63,69,71,79,87,95,127]⟩] [⟨2,3984368430393,0,12283619276788,[(0, -1769055143646)],[2,3,7,11,15,23,31,63,71,79,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1773826518359,0,7862535452720,[(2, 4421083824068),(1, -3538110287292)],[3,7,11,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,393501107456,0,5475612902744,[(1, -777459465486)],[5,7,15,23,31,63,69,71,79,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2162556251102,0,11188099985576,[(5, -5307165430938),(3, -1166189198229)],[7,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3180916475,0,2550598647068,[(3, 5311936805652)],[11,15,31,63,79,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,391910649218,0,4105517578040,[(11, -1554918930972),(7, 7082582407536)],[15,31,63,79,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3931611394748,0,22022478821670,[(7, -3952961239697)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2160965792864,0,13169250812250,[(23, 8853228009420),(15, -8845275718230)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,203456055066,0,1424192385462,[(31, 11745058426788)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,190045052390,0,4865244737546,[(5, 610368165198)],[69,71,79,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1959100196036,0,11941465312130,[(69, -7076220574584),(7, 813824220264)],[71,79,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,188454594152,0,3088237302710,[(71, 8853228009420),(15, 1017280275330)],[79,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3728155339682,0,24326441775890,[(71, -5722016383343),(23, 1017280275330)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1957509737798,0,13702568164586,[(87, 10623873611304),(79, -10614330861876),(31, 1220736330396)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 13702568164586),(63, 1424192385462)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,63,69,71,79,87,95]⟩
def initial : Sparse.Cells := [(16, 32, 23364602755587),(15, 24, -302840641810356),(14, 7, -130506586015053),(13, 9, -52927686078594),(12, 4, -56876828740682),(11, 1, -10307431978992),(10, 8, -14049930467817),(9, 8, -108010397882121),(8, 3, -53793532566989),(7, 5, -36550170752242),(6, 2, -12753431265008),(5, 3, -41934648847898),(4, 1, -10917800144190),(3, 2, -23377304876312),(2, 1, -14119937734384),(1, 1, -10140340678704),(0, 1, -12350882590738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,54,[]⟩,⟨2,12,[]⟩,⟨3,18,[]⟩]
def batchB003 : List Choice := [⟨5,14,[]⟩,⟨7,6,[]⟩,⟨11,16,[14]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨69,3,[]⟩,⟨71,2,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07379

namespace NOTTKernel.R07379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07379
