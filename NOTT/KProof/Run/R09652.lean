import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013061075066,[],[[131332983844400000,2,4,5],[22560256383710000,7,6,7],[24906550078520000,7,7,8],[5253319353776000000,32,8,500,5119,10238,5],[14512305630000000,1,0],[14512305630000000,1,1],[14512305630000000,1,2],[14512305630000000,1,3],[14512305630000000,1,4],[14512305630000000,1,5],[14512305630000000,1,6],[14512305630000000,1,7],[14512305630000000,1,8]]⟩
def wire : List Int := (([9,7,-23128840769751,26,0,0,0,2639720751953,0,0,1,1,0,2638269521390,0,1,0,1451230563,2,1,0,2638269521390,0,1,0,1451230563,3,2,1,2636818290827,0,2,2,2902461126,1,2902461126,5,2,1,2636818290827,0,1,1,2902461126,7,3,1,2635367060264] ++ ([0,2,5,4353691689,3,4353691689,11,3,1,3254419362466,0,1,3,-1852803214917,15,4,1,3252968131903,0,2,11,5804922252,7,-2470404286556,21,3,1,8707383376,0,1,5,7884332722353,23,4,1,7256152813,0,2,21,5804922252,7,10512443629804,31,5,1,624857224452,0,2] ++ [23,-3088005358195,15,13140554537255,47,5,1,6438911750646,0,1,15,-15929718093715,63,6,1,3810800843195,0,2,47,15768665444706,31,-19115661712458,127,7,1,992588801844,0,1,63,19727484289457,175,6,1,5583778848401,0,1,47,5130797413470,191,7,1,2955667940950,0,2,175,18396776352157,63,5985930315715])) ++ ([255,8,1,137455899599,0,2,191,22545696330808,127,6841063217960,267,4,1,3116963462867,0,1,11,549823598396,271,5,1,3115512232304,0,2,267,7256152815,15,687279497995,287,6,1,487401324853,0,2,271,15768665444706,31,824735397594,303,6,1,6301455851047,0,2,271,-19115661712458,47,824735397594] ++ ([319,7,1,3673344943596,0,3,303,18396776352157,287,-22301605331201,63,962191297193,383,8,1,855132902245,0,2,319,22545696330808,127,1099647196792,431,7,1,5446322948802,0,2,303,5985930315715,175,962191297193,447,8,1,2818212041351,0,3,431,21024887259608,319,6841063217960,191,1099647196792,511,9,1,0] ++ [0,3,447,25363908372159,383,7696196120205,255,1237103096391])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511],26,511,-23128840769751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2639720751953,0,13496474869449,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,2638269521390,0,13495023638886,[(0, 1451230563)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩] [⟨2,2638269521390,0,16121683315774,[(0, 1451230563)],[2,3,7,11,15,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,2636818290827,0,16118780854648,[(2, 2902461126),(1, 2902461126)],[3,7,11,15,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2636818290827,0,13492121177760,[(1, 2902461126)],[5,7,15,21,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2635367060264,0,16114427162959,[(5, 4353691689),(3, 4353691689)],[7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3254419362466,0,21836348350857,[(3, -1852803214917)],[11,15,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3252968131903,0,21830543428605,[(11, 5804922252),(7, -2470404286556)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,8707383376,0,5607788455407,[(5, 7884332722353)],[21,23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,7256152813,0,5601983533155,[(21, 5804922252),(7, 10512443629804)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,624857224452,0,8689988891350,[(23, -3088005358195),(15, 13140554537255)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6438911750646,0,43574316048514,[(15, -15929718093715)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,3810800843195,0,27805650603808,[(47, 15768665444706),(31, -19115661712458)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,992588801844,0,8078166314351,[(63, 19727484289457)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨14,5583778848401,0,42179575779356,[(47, 5130797413470)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,2955667940950,0,23782799427199,[(175, 18396776352157),(63, 5985930315715)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,137455899599,0,1237103096391,[(191, 22545696330808),(127, 6841063217960)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,3116963462867,0,23716208717333,[(11, 549823598396)],[267,271,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,3115512232304,0,23708952564518,[(267, 7256152815),(15, 687279497995)],[271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,487401324853,0,7940287119812,[(271, 15768665444706),(31, 824735397594)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6301455851047,0,48638668803170,[(271, -19115661712458),(47, 824735397594)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3673344943596,0,30241892451013,[(303, 18396776352157),(287, -22301605331201),(63, 962191297193)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,855132902245,0,7696196120205,[(319, 22545696330808),(127, 1099647196792)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,5446322948802,0,46388795631767,[(303, 5985930315715),(175, 962191297193)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2818212041351,0,25363908372159,[(431, 21024887259608),(319, 6841063217960),(191, 1099647196792)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 25363908372159),(383, 7696196120205),(255, 1237103096391)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(25, 167, 353696549410260),(24, 78, -1614978165764286),(23, 17, -612234803468775),(22, 56, -424963029920122),(21, 42, -1237480062994226),(20, 12, -508167736581854),(19, 16, -180736581872424),(18, 7, -172118607353802),(17, 2, -48854933389166),(16, 33, -56558492846117),(15, 19, -430904334607989),(14, 5, -180709187161466),(13, 14, -149797273574920),(12, 14, -425982053627318),(11, 5, -206363174228816),(10, 9, -126421251209910),(9, 4, -53057418703164),(8, 1, -15240154355709),(7, 5, -126714583760241),(6, 2, -49954580585958),(5, 3, -69360400159119),(4, 1, -23124487078062),(3, 2, -46248974156124),(2, 1, -23127389539188),(1, 1, -23127389539188),(0, 1, -23128840769751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,24,[]⟩,⟨5,65,[]⟩]
def batchB002 : List Choice := [⟨7,23,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩,⟨21,55,[46,48,49,52,53]⟩]
def batchB006 : List Choice := [⟨23,23,[16,18,21]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨127,13,[1,3,4,5,6,8,9,10,11,12]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,3,[1,2]⟩,⟨267,3,[]⟩,⟨271,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R09652

namespace NOTTKernel.R09652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09652
