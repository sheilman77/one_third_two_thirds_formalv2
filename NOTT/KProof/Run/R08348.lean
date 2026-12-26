import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007724477328,[],[[869748447164600000,0,3,4],[39040354007700000,4,5,6],[9130775479430000000,1,7],[9655596660000000,1,0],[9655596660000000,1,1],[9655596660000000,1,2],[9655596660000000,1,3],[9655596660000000,1,4],[9655596660000000,1,5],[9655596660000000,1,6]]⟩
def wire : List Int := (([8,7,-11333156288875,23,0,0,0,919836465603,0,0,1,1,0,918870905937,0,1,0,965559666,2,1,0,918870905937,0,1,0,965559666,3,2,1,917905346271,0,2,2,1931119332,1,1931119332,5,2,1,946326723989,0,1,1,-54911636104,7,3,1,945361164323] ++ [0,2,5,2896678998,3,-82367454156,11,3,1,916939786605,0,1,3,2896678998,15,4,1,944395604657,0,2,11,-109823272208,7,3862238664,21,3,1,945361164323,0,1,5,8700381150644,23,4,1,972816982375,0,2,21,-109823272208,7,8587661199438,31,5,1,971851422709,0,2]) ++ ([23,4827798330,15,-137279090260,37,3,1,526536246529,0,1,5,1259371432380,39,4,1,525570686863,0,2,37,3862238664,7,1679161909840,47,5,1,524605127197,0,2,39,4827798330,15,2098952387300,53,4,1,525570686863,0,2,37,8701346710310,21,1679161909840,55,5,1,553026504915,0,3] ++ ([53,-137279090260,39,8560205381386,23,2098952387300,63,6,1,552060945249,0,3,55,5793357996,47,-164734908312,31,2518742864760,87,5,1,1333833585069,0,1,23,-1805083013470,95,6,1,1332868025403,0,2,87,5793357996,31,-2166099616164,119,6,1,914043107609,0,2,87,2518742864760,55,-2166099616164,127,7] ++ [1,913077547943,0,3,119,6758917662,95,2938533342220,63,-2527116218858,223,7,1,419790477460,0,1,95,6391542835601,255,8,1,0,0,2,223,3358323819680,127,7304620383544])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,223,255],23,255,-11333156288875,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,919836465603,0,5826884649310,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,223,255]⟩] [⟨1,918870905937,0,5825919089644,[(0, 965559666)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,918870905937,0,6216322629720,[(0, 965559666)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,917905346271,0,6214391510388,[(2, 1931119332),(1, 1931119332)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,946326723989,0,5880830725748,[(1, -54911636104)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,945361164323,0,6296758964544,[(5, 2896678998),(3, -82367454156)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,916939786605,0,6601898371466,[(3, 2896678998)],[11,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,944395604657,0,6711721643674,[(11, -109823272208),(7, 3862238664)],[15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,945361164323,0,6325180342262,[(5, 8700381150644)],[21,23,31,53,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,972816982375,0,6882249909982,[(21, -109823272208),(7, 8587661199438)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,971851422709,0,7296247029446,[(23, 4827798330),(15, -137279090260)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,526536246529,0,4621459293368,[(5, 1259371432380)],[37,39,47,53,55,63,119,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,525570686863,0,4617597054704,[(37, 3862238664),(7, 1679161909840)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,524605127197,0,4612769256374,[(39, 4827798330),(15, 2098952387300)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,525570686863,0,4646018432422,[(37, 8701346710310),(21, 1679161909840)],[53,55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,553026504915,0,4783297522682,[(53, -137279090260),(39, 8560205381386),(23, 2098952387300)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,552060945249,0,4777504164686,[(55, 5793357996),(47, -164734908312),(31, 2518742864760)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1333833585069,0,9755660013277,[(23, -1805083013470)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,1332868025403,0,9749866655281,[(87, 5793357996),(31, -2166099616164)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,914043107609,0,7311379301206,[(87, 2518742864760),(55, -2166099616164)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,913077547943,0,7304620383544,[(119, 6758917662),(95, 2938533342220),(63, -2527116218858)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,419790477460,0,3358323819680,[(95, 6391542835601)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3358323819680),(127, 7304620383544)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(22, 68, 97340632988675),(21, 13, -23827369472990),(20, 55, -324244328289095),(19, 14, -40660111574726),(18, 13, -106917426335803),(17, 4, -18463352756824),(16, 28, -144203094546670),(15, 10, -10610734115302),(14, 2, -2433943527452),(13, 9, -85854015153873),(12, 4, -39295842779130),(11, 1, -10127730932933),(10, 9, -68982350465487),(9, 4, -11243020702944),(8, 1, -2686721214669),(7, 5, -57072245504563),(6, 2, -22654725861758),(5, 3, -34209459814381),(4, 1, -11387102365313),(3, 2, -22660519219754),(2, 1, -11332190729209),(1, 1, -11332190729209),(0, 1, -11333156288875)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,33,[]⟩,⟨5,32,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,16,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,10,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08348

namespace NOTTKernel.R08348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08348
