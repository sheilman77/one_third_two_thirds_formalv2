import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005506809266,[],[[316800935898200000,0,2,3],[544488638772300000,0,3,4],[83532335596800000,0,5,6],[5525675843650000000,1,6],[7866870380000000,1,0],[7866870380000000,1,1],[7866870380000000,1,2],[7866870380000000,1,3],[7866870380000000,1,4],[7866870380000000,1,5]]⟩
def wire : List Int := ((([7,2,-7795275523887,33,0,0,0,557287706593,0,0,1,1,0,556501019555,0,1,0,786687038,2,1,1,556501019555,0,1,0,786687038,3,2,1,555714332517,0,2,2,1573374076,1,1573374076,5,2,1,555714332517,0,1,1,1573374076,7,3,1,554927645479] ++ [0,2,5,2360061114,3,2360061114,9,2,1,555714332517,0,1,1,3169582733058,11,3,1,554927645479,0,2,9,2360061114,3,3170369420096,13,3,1,554927645479,0,2,9,2360061114,5,2360061114,15,4,1,554140958441,0,3,13,3146748152,11,3146748152,7,3146748152,18,2]) ++ ([1,555714332517,0,1,2,5446459761799,19,3,1,554927645479,0,2,18,2360061114,3,5447246448837,23,4,1,554140958441,0,2,19,3146748152,7,5448033135875,27,4,1,554140958441,0,2,19,3171156107134,11,3146748152,31,5,1,553354271403,0,3,27,3933435190,23,3933435190,15,3933435190] ++ [34,2,1,555714332517,0,1,2,1573374076,35,3,1,554927645479,0,2,34,2360061114,3,2360061114,39,4,1,554140958441,0,2,35,3146748152,7,3146748152,43,4,1,554140958441,0,2,35,3171156107134,11,3146748152,47,5,1,553354271403,0,3,43,3933435190,39,3933435190])) ++ (([15,3933435190,50,3,1,554927645479,0,2,34,5447246448837,18,2360061114,51,4,1,554140958441,0,3,50,3146748152,35,5448033135875,19,3146748152,55,5,1,553354271403,0,3,51,3933435190,39,5448819822913,23,3933435190,59,5,1,553354271403,0,3,51,3171942794172,43,3933435190,27,3933435190] ++ [63,6,1,552567584365,0,4,59,4720122228,55,4720122228,47,4720122228,31,4720122228,83,4,1,2360061114,0,1,19,3045593693428,87,5,1,1573374076,0,2,83,3933435190,23,3598161277793,91,5,1,1573374076,0,2,83,3171942794172,27,3598161277793,95,6,1,786687038,0,3]) ++ ([91,4720122228,87,4720122228,31,4150728862158,115,5,1,1573374076,0,2,83,3933435190,51,2762837921825,119,6,1,786687038,0,3,115,4720122228,87,4720122228,55,3315405506190,123,6,1,786687038,0,3,115,3172729481210,91,4720122228,59,3315405506190,127,7,1,0,0,4,123,5506809266] ++ [119,5506809266,95,5506809266,63,3867973090555])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,83,87,91,95,115,119,123,127],33,127,-7795275523887,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,557287706593,0,3884493518353,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,556501019555,0,3883706831315,[(0, 786687038)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,556501019555,0,3883706831315,[(0, 786687038)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,555714332517,0,3882133457239,[(2, 1573374076),(1, 1573374076)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,555714332517,0,3882133457239,[(1, 1573374076)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,554927645479,0,3879773396125,[(5, 2360061114),(3, 2360061114)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,555714332517,0,3330352559912,[(1, 3169582733058)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,554927645479,0,3327992498798,[(9, 2360061114),(3, 3170369420096)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,554927645479,0,3879773396125,[(9, 2360061114),(5, 2360061114)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,554140958441,0,3876626647973,[(13, 3146748152),(11, 3146748152),(7, 3146748152)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,555714332517,0,2778571662585,[(2, 5446459761799)],[18,19,23,27,31,50,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨11,554927645479,0,2776211601471,[(18, 2360061114),(3, 5447246448837)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,554140958441,0,3324845750646,[(19, 3146748152),(7, 5448033135875)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,554140958441,0,3324845750646,[(19, 3171156107134),(11, 3146748152)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,553354271403,0,3872693212783,[(27, 3933435190),(23, 3933435190),(15, 3933435190)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,555714332517,0,3882133457239,[(2, 1573374076)],[34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend [⟨16,554927645479,0,3879773396125,[(34, 2360061114),(3, 2360061114)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,554140958441,0,3876626647973,[(35, 3146748152),(7, 3146748152)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,554140958441,0,3324845750646,[(35, 3171156107134),(11, 3146748152)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,553354271403,0,3872693212783,[(43, 3933435190),(39, 3933435190),(15, 3933435190)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,554927645479,0,2776211601471,[(34, 5447246448837),(18, 2360061114)],[50,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,554140958441,0,2773064853319,[(50, 3146748152),(35, 5448033135875),(19, 3146748152)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,553354271403,0,3320912315456,[(51, 3933435190),(39, 5448819822913),(23, 3933435190)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,553354271403,0,3320912315456,[(51, 3171942794172),(43, 3933435190),(27, 3933435190)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,552567584365,0,3867973090555,[(59, 4720122228),(55, 4720122228),(47, 4720122228),(31, 4720122228)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,2360061114,0,14160366684,[(19, 3045593693428)],[83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1573374076,0,10226931494,[(83, 3933435190),(23, 3598161277793)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1573374076,0,10226931494,[(83, 3171942794172),(27, 3598161277793)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,786687038,0,5506809266,[(91, 4720122228),(87, 4720122228),(31, 4150728862158)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨29,1573374076,0,10226931494,[(83, 3933435190),(51, 2762837921825)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,786687038,0,5506809266,[(115, 4720122228),(87, 4720122228),(55, 3315405506190)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,786687038,0,5506809266,[(115, 3172729481210),(91, 4720122228),(59, 3315405506190)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 5506809266),(119, 5506809266),(95, 5506809266),(63, 3867973090555)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(32, 198, 202767646611500),(31, 40, 96131981671558),(30, 40, 34750243964954),(29, 11, 5474099592374),(28, 38, 39582348056120),(27, 9, 21822833483769),(26, 9, 9645408416100),(25, 3, 2099774038476),(24, 80, -277784577818920),(23, 20, -32415566921747),(22, 20, -46771776611880),(21, 8, -18740178126272),(20, 2, -4691338027872),(19, 20, -123989410776520),(18, 6, -27716395767150),(17, 6, -46724451921042),(16, 3, -23371666204977),(15, 1, -7792915462773),(14, 20, -74985433287013),(13, 6, -11381736603981),(12, 6, -14055133594704),(11, 3, -7037007041808),(10, 1, -2348029075050),(9, 8, -49627231792128),(8, 2, -12413101444336),(7, 3, -13867638128031),(6, 1, -4624906103791),(5, 3, -23371666204977),(4, 1, -7792915462773),(3, 2, -15585830925546),(2, 1, -7794488836849),(1, 1, -7794488836849),(0, 1, -7795275523887)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,53,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,28,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩]
def batchB015 : List Choice := [⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB015))
end NOTTKernel.R01844

namespace NOTTKernel.R01844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01844
