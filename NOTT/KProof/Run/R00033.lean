import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004388512524,[],[[391495929126700000,0,0,1],[551637727626300000,0,1,2],[15870651115000000,0,2,3],[12914227792600000,0,4,5],[2815460621480000000,1,5],[7314187540000000,1,0],[7314187540000000,1,1],[7314187540000000,1,2],[7314187540000000,1,3],[7314187540000000,1,4]]⟩
def wire : List Int := (([6,3,-5331416109751,24,0,0,0,285203155918,0,0,1,1,1,284471737164,0,1,0,731418754,2,1,1,284471737164,0,1,0,3915690710021,3,2,1,283740318410,0,2,2,1462837508,1,1462837508,4,1,1,284471737164,0,1,0,5517108695017,5,2,1,283740318410] ++ [0,2,4,1462837508,1,5517840113771,6,2,1,283740318410,0,2,4,3916422128775,2,1462837508,7,3,1,283008899656,0,3,6,2194256262,5,2194256262,3,2194256262,9,2,1,283740318410,0,1,1,160169348658,11,3,1,283008899656,0,2,9,2194256262,3,160900767412,13,3]) ++ ([1,283008899656,0,2,9,5518571532525,5,2194256262,15,4,1,282277480902,0,3,13,2925675016,11,2925675016,7,2925675016,19,3,1,283008899656,0,1,3,2194256262,23,4,1,282277480902,0,2,19,2925675016,7,2925675016,27,4,1,282277480902,0,2,19,161632186166,11,2925675016] ++ ([31,5,1,281546062148,0,3,27,3657093770,23,3657093770,15,3657093770,36,2,1,2925675016,0,1,4,692234402222,37,3,1,2194256262,0,2,36,2194256262,5,973780464370,38,3,1,2194256262,0,2,36,3917153547529,6,973780464370,39,4,1,1462837508,0,3,38,2925675016] ++ [37,2925675016,7,1255326526518,45,4,1,1462837508,0,2,37,2925675016,13,1255326526518,47,5,1,731418754,0,3,45,3657093770,39,3657093770,15,1536872588666,55,5,1,731418754,0,2,39,3657093770,23,1407730310740,63,6,1,0,0,3,55,4388512524,47,4388512524,31,1689276372888])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,36,37,38,39,45,47,55,63],24,63,-5331416109751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285203155918,0,1267760645336,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,36,37,38,39,45,47,55,63]⟩] [⟨1,284471737164,0,1267029226582,[(0, 731418754)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨2,284471737164,0,986214583188,[(0, 3915690710021)],[2,3,6,7,11,15,19,23,27,31,38,39,47,55,63]⟩] [⟨3,283740318410,0,1265566389074,[(2, 1462837508),(1, 1462837508)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨4,284471737164,0,705399939794,[(0, 5517108695017)],[4,5,6,7,13,15,23,31,36,37,38,39,45,47,55,63]⟩] [⟨5,283740318410,0,984751745680,[(4, 1462837508),(1, 5517840113771)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨6,283740318410,0,984751745680,[(4, 3916422128775),(2, 1462837508)],[6,7,15,23,31,38,39,47,55,63]⟩] (HAppend.hAppend [⟨7,283008899656,0,1263372132812,[(6, 2194256262),(5, 2194256262),(3, 2194256262)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,283740318410,0,1546381032468,[(1, 160169348658)],[9,11,13,15,27,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,283008899656,0,1544186776206,[(9, 2194256262),(3, 160900767412)],[11,15,27,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,283008899656,0,1263372132812,[(9, 5518571532525),(5, 2194256262)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,282277480902,0,1541261101190,[(13, 2925675016),(11, 2925675016),(7, 2925675016)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,283008899656,0,1415044498280,[(3, 2194256262)],[19,23,27,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,282277480902,0,1412118823264,[(19, 2925675016),(7, 2925675016)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,282277480902,0,1692933466658,[(19, 161632186166),(11, 2925675016)],[27,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,281546062148,0,1689276372888,[(27, 3657093770),(23, 3657093770),(15, 3657093770)],[31,63]⟩]) (HAppend.hAppend (List.replicate 4 (default : Site)) (HAppend.hAppend [⟨16,2925675016,0,13165537572,[(4, 692234402222)],[36,37,38,39,45,47,55,63]⟩] [⟨17,2194256262,0,10971281310,[(36, 2194256262),(5, 973780464370)],[37,39,45,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2194256262,0,10971281310,[(36, 3917153547529),(6, 973780464370)],[38,39,47,55,63]⟩] [⟨19,1462837508,0,8045606294,[(38, 2925675016),(37, 2925675016),(7, 1255326526518)],[39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,1462837508,0,8045606294,[(37, 2925675016),(13, 1255326526518)],[45,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,731418754,0,4388512524,[(45, 3657093770),(39, 3657093770),(15, 1536872588666)],[47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,731418754,0,4388512524,[(39, 3657093770),(23, 1407730310740)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(55, 4388512524),(47, 4388512524),(31, 1689276372888)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,36,37,38,39,45,47,55]⟩
def initial : Sparse.Cells := [(23, 75, 45330638111647),(22, 20, 17435725189375),(21, 30, 28229351685510),(20, 6, 7703505170898),(19, 12, 16513843962046),(18, 3, 9430493615576),(17, 3, 3201993018038),(16, 1, 877926987488),(15, 25, -42785773711638),(14, 5, -17997058472771),(13, 8, -10383846383831),(12, 2, -6739095903187),(11, 12, -14496296199286),(10, 3, 726755548258),(9, 3, -11590003966964),(8, 1, -5170515342339),(7, 6, -3668155880772),(6, 2, 2687852151819),(5, 2, 374310845548),(4, 1, 185692585266),(3, 2, -6743484415711),(2, 1, -1415725399730),(1, 1, -5330684690997),(0, 1, -5331416109751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,24,35,47,52,53,61,62,63,76,88,89]
def hB000P00000_2 : List Nat := [106,116,117,125]
def batchB000 : List Choice := [⟨1,128,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,16,[]⟩,⟨3,24,[1,18]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,20,[7,17]⟩,⟨11,12,[1,9]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,7,[1]⟩,⟨23,0,[]⟩,⟨27,2,[]⟩,⟨31,0,[]⟩,⟨36,0,[]⟩]
def batchB016 : List Choice := [⟨37,0,[]⟩,⟨38,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB016))⟩
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 7488197235181330788828712681595598784979570094124642849134759820194328112150151749801593864811789588915862721092709676098194897019652580545412798571015725581165251280654375809406449145688871405294694318314726619799410784156078354189544848207358762272413218504479432191510684336613725532532532932539011365118423038111238260542396580435723926568581358114824923448043750311211929732982007925280410533326678007560632482567831780705895721711506145754019162640608939658479665424018499239418268207942902382882116926641368008580852363179455219648601801760300800482378669799174995766009636912078871)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 1726806331675329016136110470929112005798040736298185235905841876225456011483276340566159803465481386237177768582687356698017850885670450270403868605444764878676097360281134829514074906128987464549356691842460469000223023002929993282379691218445856786664566076798701663252132450241988736036288073831966614186522488550486968837288882701010963782205635546809796144672961315686660535790050049175203135511)] 1 31),(Sparse.frame 127 [(562949953421312, 18, 7488197235181330788828712681595598784979570094124642849134759820194328112150151749801593864811789588915862721092709676098194897019652580545412798571015725581165251280654375809406449145688871405294694318314726619799410784156078354189544848207358762272413218504479432191510684336613725532532532932539011365118423038111238260542396580435723926568581358114824923448043750311211929732982007925280410533326678007560632482567831780705895721711506145754019162640608939658479665424018499239418268207942902382882116926641368008580852363179455219648601801760300800482378669799174995766009636912078871)] 10 19656943875866956642463502055429)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 128 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB016))
end NOTTKernel.R00033

namespace NOTTKernel.R00033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00033
