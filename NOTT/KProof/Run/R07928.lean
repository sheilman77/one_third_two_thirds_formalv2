import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055301354009,[],[[35196623273620000,7,6,7],[30737490955510000,7,7,8],[33283948153500000,26,5,10000,65947],[153687454777550000000,26,8,20,177],[61445948900000000,1,0],[61445948900000000,1,1],[61445948900000000,1,2],[61445948900000000,1,3],[61445948900000000,1,4],[61445948900000000,1,5],[61445948900000000,1,6],[61445948900000000,1,7],[61445948900000000,1,8]]⟩
def wire : List Int := (([9,1,-26272253757315,27,0,0,0,3461889931094,0,0,1,1,1,3455745336204,0,1,0,6144594890,2,1,1,3455745336204,0,1,0,6144594890,3,2,1,3449600741314,0,2,2,12289189780,1,12289189780,5,2,1,3449600741314,0,1,1,12289189780,7,3,1,4207436484124] ++ ([0,2,5,-2273507228430,3,-2273507228430,15,4,1,4201291889234,0,1,7,24578379560,31,5,1,5069959365810,0,1,15,-4343337382880,47,5,1,3862307812809,0,1,15,1694920382125,63,6,1,4730975289385,0,2,47,-5212004859456,31,2033904458550,95,6,1,669340372093,0,1,31,26403713962302] ++ [127,7,1,330356295668,0,2,95,2372888534975,63,30804332956019,159,6,1,4745747665032,0,1,31,1945270204668,191,7,1,4406763588607,0,2,159,2372888534975,63,2269481905446,223,7,1,345128671315,0,2,159,30804332956019,95,2269481905446,255,8,1,6144594890,0,3,223,2711872611400,191,35204951949736])) ++ ([127,2593693606224,263,4,1,4201291889234,0,1,7,24578379560,271,5,1,4195147294344,0,2,263,30722974450,15,30722974450,287,6,1,5063814770920,0,2,271,-5212004859456,31,36867569340,303,6,1,3856163217919,0,2,271,2033904458550,47,36867569340,319,7,1,4724830694495,0,3,303,-6080672336032] ++ ([287,2372888534975,63,43012164230,351,7,1,663195777203,0,2,287,30804332956019,95,43012164230,383,8,1,324211700778,0,3,351,2711872611400,319,35204951949736,127,49156759120,415,7,1,4739603070142,0,2,287,2269481905446,159,43012164230,447,8,1,4400618993717,0,3,415,2711872611400,319,2593693606224,191,49156759120] ++ [479,8,1,338984076425,0,3,415,35204951949736,351,2593693606224,223,49156759120,511,9,1,0,0,4,479,3050856687825,447,39605570943453,383,2917905307002,255,55301354010])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511],27,511,-26272253757315,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3461889931094,0,24851765010431,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3455745336204,0,24845620415541,[(0, 6144594890)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3455745336204,0,24845620415541,[(0, 6144594890)],[2,3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3449600741314,0,24833331225761,[(2, 12289189780),(1, 12289189780)],[3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3449600741314,0,24833331225761,[(1, 12289189780)],[5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4207436484124,0,27106838454191,[(5, -2273507228430),(3, -2273507228430)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4201291889234,0,27082260074631,[(7, 24578379560)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5069959365810,0,31425597457511,[(15, -4343337382880)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3862307812809,0,28241323056797,[(15, 1694920382125)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4730975289385,0,33453327916253,[(47, -5212004859456),(31, 2033904458550)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,669340372093,0,5021883495209,[(31, 26403713962302)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,330356295668,0,2648994960234,[(95, 2372888534975),(63, 30804332956019)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4745747665032,0,33571506921429,[(31, 1945270204668)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,4406763588607,0,35260253303746,[(159, 2372888534975),(63, 2269481905446)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,345128671315,0,2767173965410,[(159, 30804332956019),(95, 2269481905446)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6144594890,0,55301354010,[(223, 2711872611400),(191, 35204951949736),(127, 2593693606224)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4201291889234,0,31252828989415,[(7, 24578379560)],[263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4195147294344,0,31222106014965,[(263, 30722974450),(15, 30722974450)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5063814770920,0,36434110874421,[(271, -5212004859456),(31, 36867569340)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3856163217919,0,32042184920706,[(271, 2033904458550),(47, 36867569340)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4724830694495,0,38122857256738,[(303, -6080672336032),(287, 2372888534975),(63, 43012164230)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,663195777203,0,5629777918402,[(287, 30804332956019),(95, 43012164230)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,324211700778,0,2917905307002,[(351, 2711872611400),(319, 35204951949736),(127, 49156759120)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4739603070142,0,38255808637561,[(287, 2269481905446),(159, 43012164230)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,4400618993717,0,39605570943453,[(415, 2711872611400),(319, 2593693606224),(191, 49156759120)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,338984076425,0,3050856687825,[(415, 35204951949736),(351, 2593693606224),(223, 49156759120)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 3050856687825),(447, 39605570943453),(383, 2917905307002),(255, 55301354010)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(26, 144, 859080614030055),(25, 30, 25899728809698),(24, 45, -1298990799322902),(23, 12, -372679914501768),(22, 45, 58452829225785),(21, 12, -42490923773709),(20, 24, -761081477443737),(19, 9, -238941610941240),(18, 9, -300531840144291),(17, 6, -170832155082390),(16, 3, -85508246464545),(15, 24, 67309490916009),(14, 6, -12808120141065),(13, 9, -260462936095653),(12, 3, -92702447999181),(11, 9, -15878498519313),(10, 3, -19327116726279),(9, 6, -188496045134073),(8, 3, -80423485318170),(7, 3, -98538258613185),(6, 3, -85508246464545),(5, 3, -85581981603225),(4, 1, -26253819972645),(3, 2, -52507639945290),(2, 1, -26266109162425),(1, 1, -26266109162425),(0, 1, -26272253757315)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07928

namespace NOTTKernel.R07928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07928
