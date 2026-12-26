import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053408912447,[],[[384596449121500000,3,4,5,4],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[66761140560000000,1,0],[66761140560000000,1,1],[66761140560000000,1,2],[66761140560000000,1,3],[66761140560000000,1,4],[66761140560000000,1,5],[66761140560000000,1,6],[66761140560000000,1,7]]⟩
def wire : List Int := (([8,1,-22923807831814,22,0,0,0,3130426666838,0,0,1,1,1,3123750552782,0,1,0,6676114056,2,1,1,3123750552782,0,1,0,6676114056,3,2,1,3117074438726,0,2,2,13352228112,1,13352228112,5,2,1,3881867201581,0,1,1,-1516233297598,7,3,1,4232865785208] ++ [0,2,5,-1052995750881,3,-3347374039446,15,4,1,4226189671152,0,1,7,26704456224,23,4,1,22550482255,0,1,7,16841261211812,31,5,1,15874368199,0,2,23,33380570280,15,21051576514765,47,5,1,8065478048311,0,1,15,-19196441885795,63,6,1,3855162745358,0,2,47,25261891817718]) ++ ([31,-23035730262954,111,6,1,4216991417009,0,1,47,23090919787812,127,7,1,6676114056,0,2,111,29472207120671,63,26939406419114,133,3,1,3875191087525,0,1,5,20028342168,135,4,1,4226189671152,0,2,133,-1403994334508,7,26704456224,143,5,1,4219513557096,0,2,135,33380570280,15,33380570280] ++ ([151,5,1,15874368199,0,2,135,21051576514765,23,33380570280,159,6,1,9198254143,0,3,151,40056684336,143,25261891817718,31,40056684336,175,6,1,8058801934255,0,2,143,-23035730262954,47,40056684336,191,7,1,3848486631302,0,3,175,29472207120671,159,-26875018640113,63,46732798392,239,7,1,4210315302953] ++ [0,2,175,26939406419114,111,46732798392,255,8,1,0,0,3,239,33682522423624,191,30787893050416,127,53408912448])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255],22,255,-22923807831814,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3130426666838,0,17500227179453,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩] [⟨1,3123750552782,0,17493551065397,[(0, 6676114056)],[1,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3123750552782,0,17493551065397,[(0, 6676114056)],[2,3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3117074438726,0,17480198837285,[(2, 13352228112),(1, 13352228112)],[3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3881867201581,0,19774577125850,[(1, -1516233297598)],[5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4232865785208,0,20827572876731,[(5, -1052995750881),(3, -3347374039446)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4226189671152,0,25004507609404,[(7, 26704456224)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,22550482255,0,3986311664919,[(7, 16841261211812)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,15874368199,0,3952931094639,[(23, 33380570280),(15, 21051576514765)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,8065478048311,0,52254707149280,[(15, -19196441885795)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3855162745358,0,26992815331562,[(47, 25261891817718),(31, -23035730262954)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,4216991417009,0,29525616033119,[(47, 23090919787812)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6676114056,0,53408912448,[(111, 29472207120671),(63, 26939406419114)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,3875191087525,0,23600513274896,[(5, 20028342168)],[133,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4226189671152,0,25004507609404,[(133, -1403994334508),(7, 26704456224)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4219513557096,0,29174766228021,[(135, 33380570280),(15, 33380570280)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,15874368199,0,3952931094639,[(135, 21051576514765),(23, 33380570280)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,9198254143,0,3912874410303,[(151, 40056684336),(143, 25261891817718),(31, 40056684336)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,8058801934255,0,60260100171087,[(143, -23035730262954),(47, 40056684336)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3848486631302,0,30787893050416,[(175, 29472207120671),(159, -26875018640113),(63, 46732798392)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,4210315302953,0,33682522423624,[(175, 26939406419114),(111, 46732798392)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 33682522423624),(191, 30787893050416),(127, 53408912448)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(21, 64, 335641932743998),(20, 13, -274719455991420),(19, 39, -1053481143444332),(18, 10, -478028597828038),(17, 20, -93049685578969),(16, 7, -46884321882530),(15, 7, -181400775927234),(14, 4, -103725885463445),(13, 1, -24413336673188),(12, 12, 24601004757038),(11, 3, -66225120749698),(10, 9, -240045153627303),(9, 3, -135497880113134),(8, 6, -42118567389599),(7, 3, -27464884188985),(6, 3, -77908554455749),(5, 3, -77988667824421),(4, 1, -24433365015356),(3, 2, -45807558979292),(2, 1, -22917131717758),(1, 1, -22917131717758),(0, 1, -22923807831814)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,24,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,5,[]⟩,⟨135,4,[]⟩,⟨143,0,[]⟩]
def batchB015 : List Choice := [⟨151,4,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB015))
end NOTTKernel.R07821

namespace NOTTKernel.R07821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07821
