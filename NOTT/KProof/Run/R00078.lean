import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010274983865,[],[[74601987128900000,0,1,2],[447611922773300000,0,2,3],[456388627141500000,0,3,4],[21397462956300000,6,4],[20549967730000000,1,0],[20549967730000000,1,1],[20549967730000000,1,2],[20549967730000000,1,3],[20549967730000000,1,4]]⟩
def wire : List Int := (([5,3,-4790757682946,24,0,0,0,244149253977,0,0,1,1,1,242094257204,0,1,0,2054996773,2,1,1,242094257204,0,1,0,2054996773,3,2,1,240039260431,0,2,2,4109993546,1,4109993546,5,2,1,240039260431,0,1,1,750129864835,7,3,1,237984263658] ++ ([0,2,5,6164990319,3,6164990319,8,1,1,242094257204,0,1,0,4478174224506,9,2,1,240039260431,0,2,8,4109993546,1,4480229221279,10,2,1,240039260431,0,2,8,4109993546,2,4480229221279,11,3,1,237984263658,0,3,10,6164990319,9,6164990319,3,4482284218052,13,3] ++ [1,237984263658,0,2,9,752184861608,5,6164990319,15,4,1,235929266885,0,3,13,8219987092,11,8219987092,7,8219987092,16,1,1,8219987092,0,1,0,4799815538300,17,2,1,6164990319,0,2,16,4109993546,1,5035744805185,18,2,1,6164990319,0,2,16,4109993546,2,5035744805185])) ++ ([19,3,1,4109993546,0,3,18,6164990319,17,6164990319,3,5271674072070,21,3,1,4109993546,0,2,17,752184861608,5,5271674072070,23,4,1,2054996773,0,3,21,8219987092,19,8219987092,7,5507603338955,24,2,1,6164990319,0,2,16,4480229221279,8,471858533770,25,3,1,4109993546] ++ ([0,3,24,6164990319,17,4482284218052,9,707787800655,26,3,1,4109993546,0,3,24,6164990319,18,4482284218052,10,707787800655,27,4,1,2054996773,0,4,26,8219987092,25,8219987092,19,4484339214825,11,943717067540,29,4,1,2054996773,0,3,25,754239858381,21,8219987092,13,943717067540,31,5] ++ [1,0,0,4,29,10274983865,27,10274983865,23,10274983865,15,1179646334425])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,16,17,18,19,21,23,24,25,26,27,29,31],24,31,-4790757682946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,244149253977,0,1200196302155,[],[0,1,2,3,5,7,8,9,10,11,13,15,16,17,18,19,21,23,24,25,26,27,29,31]⟩] [⟨1,242094257204,0,1198141305382,[(0, 2054996773)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31]⟩]) (HAppend.hAppend [⟨2,242094257204,0,1198141305382,[(0, 2054996773)],[2,3,7,10,11,15,18,19,23,26,27,31]⟩] [⟨3,240039260431,0,1194031311836,[(2, 4109993546),(1, 4109993546)],[3,7,11,15,19,23,27,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,240039260431,0,960157041724,[(1, 750129864835)],[5,7,13,15,21,23,29,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,237984263658,0,1187866321517,[(5, 6164990319),(3, 6164990319)],[7,15,23,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,242094257204,0,496518495046,[(0, 4478174224506)],[8,9,10,11,13,15,24,25,26,27,29,31]⟩] [⟨7,240039260431,0,726282771612,[(8, 4109993546),(1, 4480229221279)],[9,11,13,15,25,27,29,31]⟩]) (HAppend.hAppend [⟨8,240039260431,0,726282771612,[(8, 4109993546),(2, 4480229221279)],[10,11,15,26,27,31]⟩] [⟨9,237984263658,0,953992051405,[(10, 6164990319),(9, 6164990319),(3, 4482284218052)],[11,15,27,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,237984263658,0,953992051405,[(9, 752184861608),(5, 6164990319)],[13,15,29,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,235929266885,0,1179646334425,[(13, 8219987092),(11, 8219987092),(7, 8219987092)],[15,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8219987092,0,28769954822,[(0, 4799815538300)],[16,17,18,19,21,23,24,25,26,27,29,31]⟩] [⟨13,6164990319,0,24659961276,[(16, 4109993546),(1, 5035744805185)],[17,19,21,23,25,27,29,31]⟩]) (HAppend.hAppend [⟨14,6164990319,0,24659961276,[(16, 4109993546),(2, 5035744805185)],[18,19,23,26,27,31]⟩] [⟨15,4109993546,0,18494970957,[(18, 6164990319),(17, 6164990319),(3, 5271674072070)],[19,23,27,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4109993546,0,18494970957,[(17, 752184861608),(5, 5271674072070)],[21,23,29,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2054996773,0,10274983865,[(21, 8219987092),(19, 8219987092),(7, 5507603338955)],[23,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6164990319,0,24659961276,[(16, 4480229221279),(8, 471858533770)],[24,25,26,27,29,31]⟩] [⟨19,4109993546,0,18494970957,[(24, 6164990319),(17, 4482284218052),(9, 707787800655)],[25,27,29,31]⟩]) (HAppend.hAppend [⟨20,4109993546,0,18494970957,[(24, 6164990319),(18, 4482284218052),(10, 707787800655)],[26,27,31]⟩] [⟨21,2054996773,0,10274983865,[(26, 8219987092),(25, 8219987092),(19, 4484339214825),(11, 943717067540)],[27,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,2054996773,0,10274983865,[(25, 754239858381),(21, 8219987092),(13, 943717067540)],[29,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(29, 10274983865),(27, 10274983865),(23, 10274983865),(15, 1179646334425)],[31]⟩])))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,16,17,18,19,21,23,24,25,26,27,29]⟩
def initial : Sparse.Cells := [(23, 60, 87383159416650),(22, 12, 21918245426590),(21, 24, 61740967764108),(20, 6, 14684299208139),(19, 6, 14684299208139),(18, 2, 4648562151963),(17, 12, 7524450262904),(16, 3, 2997680941860),(15, 6, 1519242655986),(14, 2, 260209967912),(13, 2, 260209967912),(12, 1, 9057855354),(11, 12, -18449459275572),(10, 3, -3144985037591),(9, 6, -1813850847450),(8, 2, -616946929788),(7, 2, -616946929788),(6, 1, -312583458440),(5, 3, -13589263235635),(4, 1, -4038572821338),(3, 2, -9569185385254),(2, 1, -4788702686173),(1, 1, -4788702686173),(0, 1, -4790757682946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,14,15,25,27,31,34,36,37,41,43,56,57,58,59,62,65,66,71,72,75,77,78,80,84,85,87,88,91,93,94,96]
def hB000P00000_2 : List Nat := [97,101,102,104,105,107,110,111,113,114,115,119,120,122,123,125,126,131]
def batchB000 : List Choice := [⟨1,132,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,65,[1,16,17,18,20,22,24,29,33,34,35,37,39,41,45,46,47,48,50,51,53,54,56,57,59,60,64]⟩]
def batchB002 : List Choice := [⟨3,37,[1,5,6,7,9,11,13,16,18,19,20,21,23,24,26,27,29,30,32,33,36]⟩]
def hB003P00000_1 : List Nat := (steps [(8,57,0,803931723595833358705226427697134317389471486898761)])
def hB003P00000_2 : List Nat := [97,98,100,101,102,104,105,108,110,111,112]
def batchB003 : List Choice := [⟨5,113,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨7,25,[1,2,3,4,6,7,8,10,11,12,14,15,16,18,19,20,22,23,24]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 34394584267572620430039000918851132511957189317776342938171594338387594475594741173195126226232564853594852760797902483732239758132590134989397174883950091290015013303090605013737262869975731120755298907234204123436622129700797247357153539396881914879322552704536066325987722896745455312007771385907877311026053931912256449450518511651473793008427822771635551719099730594140025737506338339484053241213116221124782659868423916535260352069920608965440342149050058105207495967816165113308309686462140291489916944956250711567508920270871)] 8 2267695538944419632781313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 4, 2976849114136349173284420431318001643579787885241430207358671557160824957160682089002446514933051230658058036565590615798272615448599)] 2 30727),(Sparse.frame 126 [(1125899906842624, 8, 26081779184178793248686502364723885421380658845807044388706999198454677301160442858821895268797018276795880565821387793072394964411764122326682897075207955647357130852944953469319718415861707984785217795337481460853603402930398877959078381245312442963301875916095511)] 2 30733),(Sparse.frame 127 [(1125899906842624, 16, 34394584267572620430039000918851132511957189317776342938171594338387594475594741173195126226232564853594852760797902483732239758132590134989397174883950091290015013303090605013737262869975731120755298907234204123436622129700797247357153539396881914879322552704536066325987722896745455312007771385907877311026053931912256449450518511651473793008427822771635551719099730594140025737506338339484053241213116221124782659868423916535260352069920608965440342149050058105207495967816165113308309686462140291489916944956250711567508920270871)] 5 263994505971719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 132 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 36 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 8, 12968282423246361083600559651864343224200775351192482832121714079055638492543325394992118389533642166788519215907540388024325319472974002173568979673008533977083254490516011554244189991233313821375191061911906729121315509249203356159219413882335889761730583)] 4 128903559173)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(281474976710656, 2, 9703530499141140910898692696013559243195938341585513421145620503)] 1 15),(Sparse.frame 126 [(281474976710656, 4, 77403970264143506811104831840604835516440306345918572543605308580544236750215614964487397754752897827227670371351427582721163287)] 1 15),(Sparse.frame 127 [(281474976710656, 8, 12968282423246361083600559651864343224200775351192482832121714079055638492543325394992118389533642166788519215907540388024325319472974002173568979673008533977083254490516011554244189991233313821375191061911906729121315509249203356159219413882335889761730583)] 2 30733)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 113 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R00078

namespace NOTTKernel.R00078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00078
