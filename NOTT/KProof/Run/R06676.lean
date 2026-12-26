import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003973568410,[],[[621187628180500000,0,0,1],[348306379891200000,0,3,4],[2441478118700000,0,5,6],[14032256904800000000,25,6,20,157],[5676526300000000,1,0],[5676526300000000,1,1],[5676526300000000,1,2],[5676526300000000,1,3],[5676526300000000,1,4],[5676526300000000,1,5],[5676526300000000,1,6]]⟩
def wire : List Int := (([7,1,-5467711388153,20,0,0,0,284618706506,0,0,1,1,1,284051053876,0,1,0,567652630,2,1,1,284051053876,0,1,0,6212443934435,3,2,1,283483401246,0,2,2,1135305260,1,1135305260,5,2,1,283483401246,0,1,1,1135305260,7,3,1,282915748616] ++ [0,2,5,1702957890,3,1702957890,10,2,1,283483401246,0,1,2,1135305260,11,3,1,282915748616,0,2,10,1702957890,3,1702957890,15,4,1,282348095986,0,2,11,2270610520,7,2270610520,23,4,1,282348095986,0,1,7,3485334409432,31,5,1,281780443356,0,2]) ++ ([23,2838263150,15,2838263150,37,3,1,282915748616,0,1,5,1702957890,39,4,1,282348095986,0,2,37,2270610520,7,2270610520,47,5,1,281780443356,0,2,39,2838263150,15,2838263150,55,5,1,281780443356,0,2,39,3485902062062,23,2838263150,63,6,1,281212790726,0,3] ++ [55,3405915780,47,3405915780,31,3405915780,87,5,1,1135305260,0,1,23,1430478734817,95,6,1,567652630,0,2,87,3405915780,31,1711691525543,119,6,1,567652630,0,2,87,3405915780,55,1687276744356,127,7,1,0,0,3,119,3973568410,95,3973568410,63,1968489535082]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,87,95,119,127],20,127,-5467711388153,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,284618706506,0,1724179883403,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,87,95,119,127]⟩] [⟨1,284051053876,0,1723612230773,[(0, 567652630)],[1,3,5,7,11,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,284051053876,0,1723612230773,[(0, 6212443934435)],[2,3,7,10,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,283483401246,0,1722476925513,[(2, 1135305260),(1, 1135305260)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,283483401246,0,1722476925513,[(1, 1135305260)],[5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,282915748616,0,1720773967623,[(5, 1702957890),(3, 1702957890)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨6,283483401246,0,1722476925513,[(2, 1135305260)],[10,11,15,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨7,282915748616,0,1720773967623,[(10, 1702957890),(3, 1702957890)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,282348095986,0,1718503357103,[(11, 2270610520),(7, 2270610520)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,282348095986,0,1437858219007,[(7, 3485334409432)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,281780443356,0,1715665093953,[(23, 2838263150),(15, 2838263150)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,282915748616,0,1977004324532,[(5, 1702957890)],[37,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,282348095986,0,1974733714012,[(37, 2270610520),(7, 2270610520)],[39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,281780443356,0,1971895450862,[(39, 2838263150),(15, 2838263150)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,281780443356,0,1691250312766,[(39, 3485902062062),(23, 2838263150)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,281212790726,0,1968489535082,[(55, 3405915780),(47, 3405915780),(31, 3405915780)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,1135305260,0,7379484190,[(23, 1430478734817)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,567652630,0,3973568410,[(87, 3405915780),(31, 1711691525543)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,567652630,0,3973568410,[(87, 3405915780),(55, 1687276744356)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 3973568410),(95, 3973568410),(63, 1968489535082)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(19, 48, 27491134598951),(18, 10, 14978377220338),(17, 12, 6145767910289),(16, 3, 4566399297433),(15, 26, -44901156948828),(14, 7, -1409177034927),(13, 10, -29744460859810),(12, 4, -15636263165607),(11, 1, -5464305472373),(10, 9, -13836072864371),(9, 3, 274963092982),(8, 6, -14136580325703),(7, 3, -3969163853509),(6, 1, 745867851542),(5, 3, -10181040135314),(4, 1, -5466008430263),(3, 2, -4720140578721),(2, 1, 744732546282),(1, 1, -5467143735523),(0, 1, -5467711388153)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1]
def batchB000 : List Choice := [⟨1,137,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,36,[]⟩,⟨7,10,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB015 : List Choice := [⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB015))⟩
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11850349203960910951016442545554453254801017370147731420661918500108535023074175076428750755661503930672934283999944262508002588518119886740962966310300451999723014492856516730900706902041687666208665105993493052143341828607000984864759278127969146162077873809725458515269516856568124205560273983586193709533868846115691062488026871856280311847314245724962174496597004797504920012967663897312006148529121064166774776779751341915399399813115403221380953385232787275652867643055197834440579869541464535830232288508774677148423031547433771040178365299879555091)] 9 14551691705632587985786509313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 14, 636357408807682929248641462293678032565094054164459143986717745807538690728985599321228114625851366009616186467016675608527311516346567580629922520877862080022478346255259643717778123457686581022698226219850850665558137331675105802922817340691082446689698332529525317270663726786196571045339461190521696809495817796945438081452222476680962003069490655987998996174903964225223033116068939334411567216984111977341024494220589904275303011425147780942235962223560327187)] 6 1694039873037547525),(Sparse.frame 127 [(562949953421312, 17, 11850349203960910951016442545554453254801017370147731420661918500108535023074175076428750755661503930672934283999944262508002588518119886740962966310300451999723014492856516730900706902041687666208665105993493052143341828607000984864759278127969146162077873809725458515269516856568124205560273983586193709533868846115691062488026871856280311847314245724962174496597004797504920012967663897312006148529121064166774776779751341915399399813115403221380953385232787275652867643055197834440579869541464535830232288508774677148423031547433771040178365299879555091)] 6 1694039873037555719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 137 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 41 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB015))
end NOTTKernel.R06676

namespace NOTTKernel.R06676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06676
