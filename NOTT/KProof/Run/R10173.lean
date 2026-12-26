import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009684139520,[],[[709115561988800000,0,3,4],[165710512818300000,0,6,7],[5875042006510000,7,3,4],[779413680670000000,1,5],[3867778238910000000,1,6],[2031474116400000000,1,7],[12105174400000000,1,0],[12105174400000000,1,1],[12105174400000000,1,2],[12105174400000000,1,3],[12105174400000000,1,4]]⟩
def wire : List Int := (([8,7,-8458527727039,21,0,0,0,673919190797,0,0,1,1,0,672708673357,0,1,0,1210517440,2,1,0,672708673357,0,1,0,1210517440,3,2,1,671498155917,0,2,2,2421034880,1,2421034880,5,2,1,671498155917,0,1,1,2421034880,7,3,1,816311807549] ++ [0,2,5,-434440954896,3,-434440954896,15,4,1,81572920387,0,1,7,2938955548648,23,4,1,1402605490760,0,1,7,4745980887044,31,5,1,667866603598,0,2,23,3673694435810,15,-2931468416055,39,4,1,738370439482,0,1,7,311765472268,47,5,1,3631552320,0,2,39,3673694435810]) ++ ([15,389706840335,55,5,1,1324664122693,0,2,39,4159687203833,23,389706840335,63,6,1,589925235531,0,3,55,4408433322972,47,-3517762099266,31,467648208402,95,6,1,281088779707,0,1,31,2320666943346,127,7,1,203147411640,0,2,95,545589576469,63,2707444767237,151,5,1,1199458079120,0,1] ++ ([23,2672842186383,159,6,1,464719191958,0,2,151,4408433322972,31,2875989598023,183,6,1,1121516711053,0,2,151,467648208402,55,2875989598023,191,7,1,386777823891,0,3,183,5143172210134,159,545589576469,63,3079137009663,223,7,1,77941368067,0,2,159,2707444767237,95,1422031881480,255,8,1,0] ++ [0,3,223,623530944536,191,3094222591128,127,1625179293120])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255],21,255,-8458527727039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,673919190797,0,3712714947498,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] [⟨1,672708673357,0,3711504430058,[(0, 1210517440)],[1,3,5,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,672708673357,0,3711504430058,[(0, 1210517440)],[2,3,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] [⟨3,671498155917,0,3709083395178,[(2, 2421034880),(1, 2421034880)],[3,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,671498155917,0,3709083395178,[(1, 2421034880)],[5,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,816311807549,0,4143524350074,[(5, -434440954896),(3, -434440954896)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,81572920387,0,1204568801426,[(7, 2938955548648)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1402605490760,0,8039924205172,[(7, 4745980887044)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,667866603598,0,4366229769362,[(23, 3673694435810),(15, -2931468416055)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,738370439482,0,4488556396901,[(7, 311765472268)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3631552320,0,814861961091,[(39, 3673694435810),(15, 389706840335)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1324664122693,0,8741057383329,[(39, 4159687203833),(23, 389706840335)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,589925235531,0,4332624060357,[(55, 4408433322972),(47, -3517762099266),(31, 467648208402)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,281088779707,0,2045562826016,[(31, 2320666943346)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,203147411640,0,1625179293120,[(95, 545589576469),(63, 2707444767237)],[127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,1199458079120,0,7739409034745,[(23, 2672842186383)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,464719191958,0,3330975711773,[(151, 4408433322972),(31, 2875989598023)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,1121516711053,0,8237394801262,[(151, 467648208402),(55, 2875989598023)],[183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,386777823891,0,3094222591128,[(183, 5143172210134),(159, 545589576469),(63, 3079137009663)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,77941368067,0,623530944536,[(159, 2707444767237),(95, 1422031881480)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 623530944536),(191, 3094222591128),(127, 1625179293120)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(20, 75, 157155578584332),(19, 15, 16783820419881),(18, 36, 18558344435574),(17, 9, -10267261522470),(16, 9, -1984840022859),(15, 3, -4411542168564),(14, 24, -37935866754651),(13, 6, -14130533751273),(12, 18, -75812876272458),(11, 6, -24514601567250),(10, 6, -31393655886507),(9, 3, -25732714972041),(8, 6, -28054535411349),(7, 3, -12430068727713),(6, 3, -17851144742901),(5, 3, -26668011388845),(4, 1, -8454896174719),(3, 2, -16909792349438),(2, 1, -8457317209599),(1, 1, -8457317209599),(0, 1, -8458527727039)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,58,[37]⟩]
def batchB001 : List Choice := [⟨5,53,[33]⟩,⟨7,34,[14]⟩]
def hB003P00000_1 : List Nat := [1,2,3,4,5,16,18,19,21,22,23,30,36,37,38,41,42,44,46,47,49,50,51,53,56,58,59,61,62,63,65,66,72,73,74,77,78,79,84,85,87,88,90,91,92,94,95,96]
def hB003P00000_2 : List Nat := (steps [(128,54,0,9657503051418358010294976133754081332481487609181320011719521859289661998705139263700933758708247766802278433121)])
def hB003P00000_3 : List Nat := [194,195,196,198,199,201,203,204,206,207,208,215,216,217,218,224,225,226,229,230,231,236,237,238,243,244,245,248,250,252,253]
def batchB003 : List Choice := [⟨15,254,(HAppend.hAppend hB003P00000_1 (HAppend.hAppend hB003P00000_2 hB003P00000_3))⟩]
def batchB004 : List Choice := [⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,11,[]⟩,⟨47,19,[1,2,3,4,7,10,13,16]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 10, 435007359789117836245032433040136022388468764700401009899531041409620988294569819255696294428087954657143608167515997535044409759378431055695695073982078292589548793225471582788724363564582069453224343713619909321320815998671354572340233647389205129208054599846607336851593954742653061257032579731173354352538567527300485431736533012)] 6 4577329020445718543)]
theorem rootB003 : Sparse.beginGate view 15 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(2251799813685248, 2, 86971515832654000023064719022734052478007729081984126130699031490580)] 1 127),(Sparse.frame 125 [(2251799813685248, 10, 221729090177365336027111592132535374780140119315865837202639170347914349392593861310392682514113485642893484120002632879208834281003627456446887784133828146348869804021847474652834563199577956611063948355596672508725994425175216229125511259418992901599559444655323272882263633563855285896127973118908941147993151962548719470719379936641044)] 5 2235023935764511),(Sparse.frame 126 [(2251799813685248, 10, 224899114413241174078173578184507871461145426419677162347310680163085134761943330872309805985799411618168085196811229688880691455718954196334258614533637362697239632848846768779454077250062421294237494400200628095209181109906816601623980875044766480079823959345302385640131827440972284123624250095520363768281170230264289794011641200635924)] 5 2235023935764511),(Sparse.frame 127 [(1125899906842624, 10, 435007359789117836245032433040136022388468764700401009899531041409620988294569819255696294428087954657143608167515997535044409759378431055695695073982078292589548793225471582788724363564582069453224343713619909321320815998671354572340233647389205129208054599846607336851593954742653061257032579731173354352538567527300485431736533012)] 5 2235023935764511)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB003P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 4, 3154824383430897698150867323320655493078781512021307845033703491890606479997363022539664131800014355962396630846112358499577292317708308)] 2 260159),(Sparse.frame 126 [(2251799813685248, 10, 224899114413241174078173578184507871461145426419677162347310680163085134761943330872309805985799411618168085196811229688880691455718954196334258614533637362697239632848846768779454077250062421294237494400200628095209181109906816601623980875044766480079823959345302385640131827440972284123624250095520363768281170230264289794011641200635924)] 2 260191),(Sparse.frame 127 [(1125899906842624, 10, 435007359789117836245032433040136022388468764700401009899531041409620988294569819255696294428087954657143608167515997535044409759378431055695695073982078292589548793225471582788724363564582069453224343713619909321320815998671354572340233647389205129208054599846607336851593954742653061257032579731173354352538567527300485431736533012)] 5 2235023935764511)]
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 sB003P00000_2 192 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 sB003P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_3 : Sparse.Segment view sB003P00000_2 192 hB003P00000_3 [] 254 :=
  FilterStep.segment view sB003P00000_2 192 hB003P00000_3 [] 62 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB003 (Sparse.join passB003P00000_1 (Sparse.join passB003P00000_2 passB003P00000_3))
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R10173

namespace NOTTKernel.R10173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10173
