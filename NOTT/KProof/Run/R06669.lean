import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007568878451,[],[[719265778293700000,0,0,1],[59282363776800000,0,4,5],[4879579867360000,7,0,1],[36439726231800000,4,3,4],[4214817665250000,7,4,5],[45272357698100000,4,5,6],[24397899336800000000,25,6,20,157],[10812683500000000,1,0],[10812683500000000,1,1],[10812683500000000,1,2],[10812683500000000,1,3],[10812683500000000,1,4],[10812683500000000,1,5],[10812683500000000,1,6]]⟩
def wire : List Int := (([7,1,-5848296396265,28,0,0,0,616808822785,0,0,1,1,1,6487610096,0,1,0,610321212689,2,1,1,1163171938273,0,1,0,6646294667449,3,2,1,552850725584,0,2,2,1220642425378,1,-1092726230976,5,2,1,143123911221,0,1,1,-273272602250,7,3,1,716015147406] ++ ([0,2,5,-1718673708555,3,-489493265466,10,2,1,771165286909,0,1,2,784013302728,11,3,1,160844074220,0,2,10,1830963638067,3,1176019954092,15,4,1,324008496042,0,2,11,-652657687288,7,1568026605456,23,4,1,526561961083,0,1,7,757812745292,31,5,1,134555309719,0,2] ++ [23,1960033256820,15,947265931615,37,3,1,77842556011,0,1,5,788667703398,39,4,1,650733792196,0,2,37,-2291564944740,7,853949058608,47,5,1,258727140832,0,2,39,1960033256820,15,919230413818,55,5,1,461280605873,0,2,39,947265931615,23,326406776050,63,6,1,69273954509,0,3])) ++ ([55,2352039908184,47,1136719117938,31,391688131260,66,2,1,1093897983764,0,1,2,138547909018,67,3,1,483576771075,0,2,66,1830963638067,3,207821863527,71,4,1,646741192897,0,2,67,-652657687288,7,277095818036,74,3,1,701891332400,0,2,66,1176019954092,10,207821863527,75,4,1,91570119711] ++ ([0,3,74,2441284850756,67,1568026605456,11,277095818036,79,5,1,254734541533,0,3,75,-815822109110,71,1960033256820,15,346369772545,87,5,1,457288006574,0,2,71,947265931615,23,346369772545,95,6,1,65281355210,0,3,87,2352039908184,79,1136719117938,31,415643727054,103,5,1,581459837687,0,2] ++ [71,919230413818,39,346369772545,111,6,1,189453186323,0,3,103,2352039908184,79,984511769028,47,415643727054,119,6,1,392006651364,0,3,103,1136719117938,87,391688131260,55,415643727054,127,7,1,0,0,4,119,2744046559548,111,1326172304261,95,456969486470,63,484917681563])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,66,67,71,74,75,79,87,95,103,111,119,127],28,127,-5848296396265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,616808822785,0,1748577249139,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,66,67,71,74,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,6487610096,0,1138256036450,[(0, 610321212689)],[1,3,5,7,11,15,23,31,37,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] [⟨2,1163171938273,0,3451624692804,[(0, 6646294667449)],[2,3,7,10,11,15,23,31,39,47,55,63,66,67,71,74,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,552850725584,0,2230982267426,[(2, 1220642425378),(1, -1092726230976)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,143123911221,0,1669232042040,[(1, -273272602250)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,716015147406,0,3387905750595,[(5, -1718673708555),(3, -489493265466)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨6,771165286909,0,2885925951401,[(2, 784013302728)],[10,11,15,31,47,63,74,75,79,95,111,127]⟩] (HAppend.hAppend [⟨7,160844074220,0,1054962313334,[(10, 1830963638067),(3, 1176019954092)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,324008496042,0,1819879145139,[(11, -652657687288),(7, 1568026605456)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,526561961083,0,2832646470344,[(7, 757812745292)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,134555309719,0,872613213524,[(23, 1960033256820),(15, 947265931615)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,77842556011,0,1290105111581,[(5, 788667703398)],[37,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,650733792196,0,3581670056321,[(37, -2291564944740),(7, 853949058608)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,258727140832,0,1621636799501,[(39, 1960033256820),(15, 919230413818)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,461280605873,0,2836957589747,[(39, 947265931615),(23, 326406776050)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,69273954509,0,484917681563,[(55, 2352039908184),(47, 1136719117938),(31, 391688131260)],[63,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,1093897983764,0,4176856738821,[(2, 138547909018)],[66,67,71,74,75,79,87,95,103,111,119,127]⟩] [⟨17,483576771075,0,2345893100754,[(66, 1830963638067),(3, 207821863527)],[67,71,75,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,646741192897,0,3553721861228,[(67, -652657687288),(7, 277095818036)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨19,701891332400,0,3219151346054,[(66, 1176019954092),(10, 207821863527)],[74,75,79,95,111,127]⟩] (HAppend.hAppend [⟨20,91570119711,0,777866495298,[(74, 2441284850756),(67, 1568026605456),(11, 277095818036)],[75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,254734541533,0,1593688604408,[(75, -815822109110),(71, 1960033256820),(15, 346369772545)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,457288006574,0,2809009394654,[(71, 947265931615),(23, 346369772545)],[87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,65281355210,0,456969486470,[(87, 2352039908184),(79, 1136719117938),(31, 415643727054)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,581459837687,0,3678212212445,[(71, 919230413818),(39, 346369772545)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,189453186323,0,1326172304261,[(103, 2352039908184),(79, 984511769028),(47, 415643727054)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,392006651364,0,2744046559548,[(103, 1136719117938),(87, 391688131260),(55, 415643727054)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 2744046559548),(111, 1326172304261),(95, 456969486470),(63, 484917681563)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,66,67,71,74,75,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(27, 130, 127152939591374),(26, 26, -47800976266479),(25, 40, 9436202482755),(24, 10, -24848966545285),(23, 38, 21194161184356),(22, 9, -18301387123828),(21, 20, -1142244033815),(20, 8, 14644383773227),(19, 2, 3902399571733),(18, 6, -14776561523726),(17, 3, -1128907172667),(16, 1, 936546180202),(15, 26, -10041250734444),(14, 7, -22452513047464),(13, 10, -11939658671085),(12, 4, -16973266594647),(11, 1, -4722580082428),(10, 9, -7005742733903),(9, 3, -10247530507427),(8, 6, -8321907586626),(7, 3, 1452954402173),(6, 1, 1582011573912),(5, 3, -12520968743303),(4, 1, -5511247785826),(3, 2, -4312060717990),(2, 1, 797998271184),(1, 1, -5237975183576),(0, 1, -5848296396265)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,15,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨37,5,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨74,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R06669

namespace NOTTKernel.R06669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06669
