import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054136606869,[],[[36795494860300000,4,4,5],[43755997804310000,7,5,6],[8868606690750000000,1,7],[33206826728280000000,1,8],[1060932286145000000000,5,6,8],[60151785410000000,1,0],[60151785410000000,1,1],[60151785410000000,1,2],[60151785410000000,1,3],[60151785410000000,1,4],[60151785410000000,1,5],[60151785410000000,1,6]]⟩
def wire : List Int := ((([9,7,-41328149115591,35,0,0,0,4249649591687,0,0,1,1,0,4243634413146,0,1,0,6015178541,2,1,0,4243634413146,0,1,0,6015178541,3,2,1,4237619234605,0,2,2,12030357082,1,12030357082,5,2,1,6412893966436,0,1,1,-4338519106580,7,3,1,6406878787895] ++ [0,2,5,18045535623,3,-6507778659870,11,3,1,4231604056064,0,1,3,18045535623,15,4,1,6427650729613,0,2,11,-8784186694196,7,-83087766872,21,3,1,6012136719034,0,1,5,1202271742206,23,4,1,6006121540493,0,2,21,24060714164,7,1603028989608,31,5,1,6026893482211,0,2]) ++ ([23,-103859708590,15,2003786237010,47,5,1,1299648273560,0,1,15,25640012280265,63,6,1,898891026158,0,2,47,2404543484412,31,30768014736318,69,3,1,8660613996036,0,1,5,-6743160088800,71,4,1,8654598817495,0,2,69,24060714164,7,-8990880118400,79,5,1,8675370759213,0,2,71,-103859708590] ++ [15,-11238600148000,85,4,1,8259856748634,0,2,69,1603028989608,21,-8990880118400,87,5,1,8253841570093,0,3,85,30075892705,71,2003786237010,23,-11238600148000,95,6,1,8274613511811,0,3,87,-124631650308,79,2404543484412,31,-13486320177600,111,6,1,3547368303160,0,2,79,30768014736318,47,-13486320177600,127,7])) ++ (([1,3146611055758,0,3,111,2805300731814,95,35896017192371,63,-15734040207200,159,6,1,5140032813136,0,1,31,5321164014450,191,7,1,12030357083,0,2,159,35896017192371,63,6208024683525,223,7,1,7387752842736,0,2,159,-15734040207200,95,6208024683525,255,8,1,2259750386683,0,3,223,41024019648424,191,-17981760236800] ++ [127,7094885352600,325,4,1,6400863609353,0,1,69,9039001546732,327,5,1,6394848430812,0,2,325,30075892705,71,11298751933415,335,6,1,6415620372530,0,2,327,-124631650308,79,13558502320098,341,5,1,6000106361951,0,2,325,2003786237010,85,11298751933415,343,6,1,5994091183410,0,3,341,36091071246]) ++ ([327,2404543484412,87,13558502320098,351,7,1,6014863125128,0,3,343,-145403592026,335,2805300731814,95,15818252706781,367,7,1,1287617916477,0,2,335,35896017192371,111,15818252706781,383,8,1,886860669075,0,3,367,3206057979216,351,41024019648424,127,18078003093464,479,8,1,5128002456053,0,2,351,7094885352600,223,18078003093464] ++ [511,9,1,0,0,3,479,46152022104477,383,7981746021675,255,20337753480147])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,325,327,335,341,343,351,367,383,479,511],35,511,-41328149115591,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4249649591687,0,27860478068599,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,325,327,335,341,343,351,367,383,479,511]⟩] [⟨1,4243634413146,0,27854462890058,[(0, 6015178541)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,325,327,335,341,343,351,367,383,479,511]⟩]) (HAppend.hAppend [⟨2,4243634413146,0,27854462890058,[(0, 6015178541)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩] [⟨3,4237619234605,0,27842432532976,[(2, 12030357082),(1, 12030357082)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6412893966436,0,36543531460300,[(1, -4338519106580)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,325,327,335,341,343,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6406878787895,0,36525485924677,[(5, 18045535623),(3, -6507778659870)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,327,335,343,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4231604056064,0,27824386997353,[(3, 18045535623)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6427650729613,0,36608573691549,[(11, -8784186694196),(7, -83087766872)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6012136719034,0,39252233668764,[(5, 1202271742206)],[21,23,31,63,85,87,95,127,159,191,223,255,341,343,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6006121540493,0,39228172954600,[(21, 24060714164),(7, 1603028989608)],[23,31,63,87,95,127,159,191,223,255,343,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6026893482211,0,39332032663190,[(23, -103859708590),(15, 2003786237010)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1299648273560,0,10968561411284,[(15, 25640012280265)],[47,63,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,898891026158,0,8564017926872,[(47, 2404543484412),(31, 30768014736318)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,8660613996036,0,56028266982391,[(5, -6743160088800)],[69,71,79,85,87,95,111,127,223,255,325,327,335,341,343,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,8654598817495,0,57670211735400,[(69, 24060714164),(7, -8990880118400)],[71,79,87,95,111,127,223,255,327,335,343,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8675370759213,0,57774071443990,[(71, -103859708590),(15, -11238600148000)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,8259856748634,0,60195205082734,[(69, 1603028989608),(21, -8990880118400)],[85,87,95,127,223,255,341,343,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8253841570093,0,61831134657202,[(85, 30075892705),(71, 2003786237010),(23, -11238600148000)],[87,95,127,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8274613511811,0,61955766307510,[(87, -124631650308),(79, 2404543484412),(31, -13486320177600)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3547368303160,0,27006056707672,[(79, 30768014736318),(47, -13486320177600)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,3146611055758,0,26059749115139,[(111, 2805300731814),(95, 35896017192371),(63, -15734040207200)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,5140032813136,0,38252010435718,[(31, 5321164014450)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,12030357083,0,2355993243347,[(159, 35896017192371),(63, 6208024683525)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,7387752842736,0,61361773128571,[(159, -15734040207200),(95, 6208024683525)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2259750386683,0,20337753480147,[(223, 41024019648424),(191, -17981760236800),(127, 7094885352600)],[255,511]⟩] (List.replicate 69 (default : Site))) (HAppend.hAppend [⟨25,6400863609353,0,46989265435659,[(69, 9039001546732)],[325,327,335,341,343,351,367,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,6394848430812,0,46959189542954,[(325, 30075892705),(71, 11298751933415)],[327,335,343,351,367,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,6415620372530,0,47083821193262,[(327, -124631650308),(79, 13558502320098)],[335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,6000106361951,0,48896453149319,[(325, 2003786237010),(85, 11298751933415)],[341,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨29,5994091183410,0,48860362078073,[(341, 36091071246),(327, 2404543484412),(87, 13558502320098)],[343,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,6014863125128,0,49005765670099,[(343, -145403592026),(335, 2805300731814),(95, 15818252706781)],[351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,1287617916477,0,11187804000891,[(335, 35896017192371),(111, 15818252706781)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,886860669075,0,7981746021675,[(367, 3206057979216),(351, 41024019648424),(127, 18078003093464)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨33,5128002456053,0,46152022104477,[(351, 7094885352600),(223, 18078003093464)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 46152022104477),(383, 7981746021675),(255, 20337753480147)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,325,327,335,341,343,351,367,383,479]⟩
def initial : Sparse.Cells := [(34, 357, 2098601152291812),(33, 97, -3262832987836470),(32, 144, -612525539937336),(31, 28, -315205541329986),(30, 60, -2448995397181842),(29, 18, -736731565716672),(28, 3, -123013567044504),(27, 14, -616286459192030),(26, 5, -218770492720482),(25, 1, -43364811585698),(24, 116, -2011337294886903),(23, 37, -1908416826268796),(22, 23, -192638712926015),(21, 9, -365089761890760),(20, 56, -1411903576982980),(19, 14, -422918860726084),(18, 28, -1575545393651936),(17, 10, -542663519788464),(16, 2, -104250045562646),(15, 9, -518919329100890),(14, 4, -220630764761149),(13, 1, -52403813132430),(12, 14, -237525451335944),(11, 5, -113480063364056),(10, 9, -412980238020810),(9, 4, -180903605606119),(8, 1, -44458381301424),(7, 5, -241680124765381),(6, 2, -82584116088690),(5, 3, -141278371987683),(4, 1, -45660653043630),(3, 2, -82620207159936),(2, 1, -41322133937050),(1, 1, -41322133937050),(0, 1, -41328149115591)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨11,17,[]⟩,⟨15,16,[]⟩]
def batchB005 : List Choice := [⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨325,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09050

namespace NOTTKernel.R09050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09050
