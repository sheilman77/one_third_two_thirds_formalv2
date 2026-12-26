import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002551712327,[],[[563386673336800000,0,6,7],[375093572685900000,0,7,8],[17313007971900000,4,5,6],[2210337300265000000,32,8,200,1849,9245,3],[2835235920000000,1,0],[2835235920000000,1,1],[2835235920000000,1,2],[2835235920000000,1,3],[2835235920000000,1,4],[2835235920000000,1,5],[2835235920000000,1,6],[2835235920000000,1,7],[2835235920000000,1,8]]⟩
def wire : List Int := (([9,7,-7167520861574,20,0,0,0,444619172379,0,0,1,1,0,444335648787,0,1,0,283523592,2,1,0,444335648787,0,1,0,283523592,3,2,1,444052125195,0,2,2,567047184,1,567047184,5,2,1,444052125195,0,1,1,567047184,7,3,1,443768601603] ++ [0,2,5,850570776,3,850570776,15,4,1,456088947815,0,1,7,-49281384848,31,5,1,468409294027,0,1,15,-61601731060,47,5,1,270071474701,0,1,15,930087365570,63,6,1,282391820913,0,2,47,-73922077272,31,1116104838684,95,6,1,628651980351,0,1,31,-961456117944]) ++ ([127,7,1,442634507237,0,2,95,1302122311798,63,-1121698804268,143,5,1,455805424223,0,1,15,5635284351328,159,6,1,468125770435,0,2,143,-73922077272,31,5635567874920,175,6,1,269787951109,0,2,143,1116104838684,47,5635567874920,191,7,1,282108297321,0,3,175,-86242423484,159,1302122311798] ++ [63,5635851398512,223,7,1,628368456759,0,2,159,-1121698804268,95,1984665144,255,8,1,442350983645,0,3,223,1488139784912,191,-1281941490592,127,2268188736,383,8,1,283523592,0,1,127,7289743596019,511,9,1,0,0,2,383,2551712328,255,3981158852805]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511],20,511,-7167520861574,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,444619172379,0,3670313282275,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩] [⟨1,444335648787,0,3670029758683,[(0, 283523592)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,444335648787,0,3670029758683,[(0, 283523592)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩] [⟨3,444052125195,0,3669462711499,[(2, 567047184),(1, 567047184)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,444052125195,0,3669462711499,[(1, 567047184)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,443768601603,0,3668612140723,[(5, 850570776),(3, 850570776)],[7,15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,456088947815,0,3717893525571,[(7, -49281384848)],[15,31,47,63,95,127,143,159,175,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,468409294027,0,3977833075957,[(15, -61601731060)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,270071474701,0,2787806160001,[(15, 930087365570)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,282391820913,0,2861728237273,[(47, -73922077272),(31, 1116104838684)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,628651980351,0,5285549353339,[(31, -961456117944)],[95,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,442634507237,0,3983427041541,[(95, 1302122311798),(63, -1121698804268)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,455805424223,0,3729079777413,[(15, 5635284351328)],[143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,468125770435,0,4001339674011,[(143, -73922077272),(31, 5635567874920)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,269787951109,0,2612974938729,[(143, 1116104838684),(47, 5635567874920)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,282108297321,0,2699217362213,[(175, -86242423484),(159, 1302122311798),(63, 5635851398512)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,628368456759,0,5469298637717,[(159, -1121698804268),(95, 1984665144)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,442350983645,0,3981158852805,[(223, 1488139784912),(191, -1281941490592),(127, 2268188736)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,283523592,0,2551712328,[(127, 7289743596019)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 2551712328),(255, 3981158852805)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,383]⟩
def initial : Sparse.Cells := [(19, 45, 18101647520745),(18, 9, 510788170881),(17, 36, -125753824762068),(16, 9, -41323337067270),(15, 18, -9672308433684),(14, 6, -3339473337714),(13, 6, -9884621375472),(12, 3, -4739450260626),(11, 9, -65096904193290),(10, 3, -24714476861622),(9, 6, -37558601441454),(8, 3, -18855041217900),(7, 3, -21830108507790),(6, 3, -21645303314610),(5, 3, -21497459160066),(4, 1, -7166670290798),(3, 2, -14333340581596),(2, 1, -7167237337982),(1, 1, -7167237337982),(0, 1, -7167520861574)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,111,[]⟩]
def batchB001 : List Choice := [⟨5,111,[]⟩]
def batchB002 : List Choice := [⟨7,72,[]⟩]
def batchB003 : List Choice := [⟨15,40,[]⟩,⟨31,14,[]⟩,⟨47,12,[]⟩,⟨63,6,[]⟩,⟨95,4,[]⟩,⟨127,3,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 218424232136496305944320533399500426142834183560026047811180598635746248601000076501753389345013978137874886664778646527854354144065977350704524661383732577072951247615330349510904584728638827322582440190345185406678695751439816327491923544736263045387289721106924386036464758037454366185972712183444835860477273326824256741810157800623487298340035065883649598032725604145894747156878579242168011092683769831187252358738713829236064514712774637435341003387774900265522120437669536048143031108364878922534413968227528389104671724934056226689043)] 8 19198709419771559067793411)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 218424232136496305944320533399500426142834183560026047811180598635746248601000076501753389345013978137874886664778646527854354144065977350704524661383732577072951247615330349510904584728638827322582440190345185406678695751439816327491923544736263045387289721106924386036464758037454366185972712183444835860477273326824256741810157800623487298340035065883649598032725604145894747156878579242168011092683769831187252358738713829236064514712774637435341003387774900265522120437669536048143031108364878922534413968227528389104671724934056226689043)] 4 1091320281135)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 111 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 109212116068244091603755206608343521962393865899139932992833808542989667666067445279735047790216039699986167349541870969527079589345448010909999028664098862161937994526338160641969021109478923770677613969703622500903878634818376628141736277419112049038483495138207199318787169169153010419102057499484502413520158007940256082012615443178214409094178859698339608619842362381831743043438914327606082880012777270087954153567716764492793266949243795058826393199880864673577975980184186939353207738733751399863929477759376415284315463388125667303443)] 8 19198709419771559067793413)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 109212116068244091603755206608343521962393865899139932992833808542989667666067445279735047790216039699986167349541870969527079589345448010909999028664098862161937994526338160641969021109478923770677613969703622500903878634818376628141736277419112049038483495138207199318787169169153010419102057499484502413520158007940256082012615443178214409094178859698339608619842362381831743043438914327606082880012777270087954153567716764492793266949243795058826393199880864673577975980184186939353207738733751399863929477759376415284315463388125667303443)] 4 1091320281135)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 111 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R10614

namespace NOTTKernel.R10614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10614
