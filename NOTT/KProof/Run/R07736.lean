import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,159],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058272726366,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[64747473740000000,1,0],[64747473740000000,1,1],[64747473740000000,1,2],[64747473740000000,1,3],[64747473740000000,1,4],[64747473740000000,1,5],[64747473740000000,1,6],[64747473740000000,1,7],[64747473740000000,1,8]]⟩
def wire : List Int := (([9,1,-37797614549747,23,0,0,0,5058272726366,0,0,1,1,1,5051797978992,0,1,0,6474747374,2,1,1,5051797978992,0,1,0,6474747374,3,2,1,5045323231618,0,2,2,12949494748,1,12949494748,5,2,1,5045323231618,0,1,1,12949494748,7,3,1,5038848484244] ++ [0,2,5,19424242122,3,19424242122,15,4,1,5032373736870,0,1,7,25898989496,23,4,1,5032373736870,0,1,7,25898989496,31,5,1,5025898989496,0,2,23,32373736870,15,32373736870,47,5,1,25898989496,0,1,15,25032373736870,63,6,1,19424242122,0,2,47,38848484244]) ++ ([31,30038848484244,79,5,1,5025898989496,0,1,15,32373736870,95,6,1,5019424242122,0,2,79,38848484244,31,38848484244,111,6,1,19424242122,0,2,79,30038848484244,47,38848484244,127,7,1,12949494748,0,3,111,45323231618,95,35045323231618,63,45323231618,159,6,1,10019424242122,0,1] ++ ([31,-29961151515756,191,7,1,5012949494748,0,2,159,35045323231618,63,-34954676768382,223,7,1,10012949494748,0,2,159,45323231618,95,-34954676768382,255,8,1,5006474747374,0,3,223,40051797978992,191,51797978992,127,-39948202021008,415,7,1,5012949494748,0,1,159,35045323231618,447,8,1,6474747374,0,2] ++ [415,40051797978992,191,40051797978992,479,8,1,5006474747374,0,2,415,51797978992,223,40051797978992,511,9,1,0,0,3,479,45058272726366,447,58272726366,255,45058272726366])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511],23,511,-37797614549747,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058272726366,0,30291363631830,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨1,5051797978992,0,30284888884456,[(0, 6474747374)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5051797978992,0,30284888884456,[(0, 6474747374)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5045323231618,0,30271939389708,[(2, 12949494748),(1, 12949494748)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5045323231618,0,30271939389708,[(1, 12949494748)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5038848484244,0,30252515147586,[(5, 19424242122),(3, 19424242122)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5032373736870,0,30226616158090,[(7, 25898989496)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5032373736870,0,35226616158090,[(7, 25898989496)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5025898989496,0,35194242421220,[(23, 32373736870),(15, 32373736870)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,25898989496,0,5194242421220,[(15, 25032373736870)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,19424242122,0,5155393936976,[(47, 38848484244),(31, 30038848484244)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5025898989496,0,35194242421220,[(15, 32373736870)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5019424242122,0,40155393936976,[(79, 38848484244),(31, 38848484244)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,19424242122,0,5155393936976,[(79, 30038848484244),(47, 38848484244)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,12949494748,0,5110070705358,[(111, 45323231618),(95, 35045323231618),(63, 45323231618)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,10019424242122,0,75155393936976,[(31, -29961151515756)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,5012949494748,0,40110070705358,[(159, 35045323231618),(63, -34954676768382)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10012949494748,0,85110070705358,[(159, 45323231618),(95, -34954676768382)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5006474747374,0,45058272726366,[(223, 40051797978992),(191, 51797978992),(127, -39948202021008)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨19,5012949494748,0,40110070705358,[(159, 35045323231618)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6474747374,0,58272726366,[(415, 40051797978992),(191, 40051797978992)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,5006474747374,0,45058272726366,[(415, 51797978992),(223, 40051797978992)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 45058272726366),(447, 58272726366),(255, 45058272726366)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(22, 96, 599399911879968),(21, 21, -653854996529943),(20, 21, 51145003470057),(19, 6, -195697929739650),(18, 54, -2178484276791282),(17, 15, -1059244824349125),(16, 15, -594244824349125),(15, 6, -405969869129358),(14, 24, -167791718958600),(13, 6, -60969869129358),(12, 9, -338954803694037),(11, 3, -113101480017411),(10, 9, -83954803694037),(9, 3, -38101480017411),(8, 6, -226202960034822),(7, 3, -113198601228021),(6, 3, -113198601228021),(5, 3, -113276298196509),(4, 1, -37778190307625),(3, 2, -75556380615250),(2, 1, -37791139802373),(1, 1, -37791139802373),(0, 1, -37797614549747)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07736

namespace NOTTKernel.R07736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,159],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07736
