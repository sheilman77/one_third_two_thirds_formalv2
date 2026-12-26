import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001091675304,[],[[895212656092600000,0,0,1],[26427014893100000,0,4,5],[48905932732000000,0,6,7],[14727198141150000000,25,7,20,173],[1364594130000000,1,0],[1364594130000000,1,1],[1364594130000000,1,2],[1364594130000000,1,3],[1364594130000000,1,4],[1364594130000000,1,5],[1364594130000000,1,6],[1364594130000000,1,7]]⟩
def wire : List Int := (([8,1,-5792913185308,20,0,0,0,295635638127,0,0,1,1,1,295499178714,0,1,0,136459413,2,1,1,295499178714,0,1,0,8952263020339,3,2,1,295362719301,0,2,2,272918826,1,272918826,5,2,1,295362719301,0,1,1,272918826,7,3,1,295226259888] ++ [0,2,5,409378239,3,409378239,11,3,1,295226259888,0,1,3,409378239,15,4,1,295089800475,0,2,11,545837652,7,545837652,21,3,1,295226259888,0,1,5,409378239,23,4,1,295089800475,0,2,21,545837652,7,545837652,31,5,1,294953341062,0,2]) ++ ([23,682297065,15,682297065,43,4,1,295089800475,0,1,11,264815986583,47,5,1,294953341062,0,2,43,682297065,15,264952445996,63,6,1,294816881649,0,2,47,818756478,31,818756478,79,5,1,294953341062,0,1,15,682297065,95,6,1,294816881649,0,2,79,818756478] ++ [31,818756478,111,6,1,294816881649,0,2,79,265088905409,47,818756478,127,7,1,294680422236,0,3,111,955215891,95,955215891,63,955215891,191,7,1,136459413,0,1,63,2551822282972,255,8,1,0,0,2,191,1091675304,127,2357443377888]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255],20,255,-5792913185308,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,295635638127,0,2361264241452,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255]⟩] [⟨1,295499178714,0,2361127782039,[(0, 136459413)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,295499178714,0,2361127782039,[(0, 8952263020339)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,191,255]⟩] [⟨3,295362719301,0,2360854863213,[(2, 272918826),(1, 272918826)],[3,7,11,15,23,31,43,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,295362719301,0,2360854863213,[(1, 272918826)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,295226259888,0,2360445484974,[(5, 409378239),(3, 409378239)],[7,15,23,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,295226259888,0,2360445484974,[(3, 409378239)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,295089800475,0,2359899647322,[(11, 545837652),(7, 545837652)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,295226259888,0,2360445484974,[(5, 409378239)],[21,23,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,295089800475,0,2359899647322,[(21, 545837652),(7, 545837652)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,294953341062,0,2359217350257,[(23, 682297065),(15, 682297065)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,295089800475,0,2359899647322,[(11, 264815986583)],[43,47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,294953341062,0,2359217350257,[(43, 682297065),(15, 264952445996)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,294816881649,0,2358398593779,[(47, 818756478),(31, 818756478)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,294953341062,0,2359217350257,[(15, 682297065)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,294816881649,0,2358398593779,[(79, 818756478),(31, 818756478)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,294816881649,0,2358398593779,[(79, 265088905409),(47, 818756478)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,294680422236,0,2357443377888,[(111, 955215891),(95, 955215891),(63, 955215891)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,136459413,0,1091675304,[(63, 2551822282972)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 1091675304),(127, 2357443377888)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(19, 58, 7894415300882),(18, 16, 3751046333465),(17, 42, -94886719708743),(16, 12, -21548695859818),(15, 14, -36300032722260),(14, 5, -11050078348713),(13, 16, -37078110194087),(12, 7, -11829793333496),(11, 2, -2102430323568),(10, 9, -25261416964239),(9, 4, -14214067803786),(8, 1, -5792094428830),(7, 5, -11053489834038),(6, 2, -2632062296734),(5, 3, -8424156725564),(4, 1, -5792503807069),(3, 2, -2632881053212),(2, 1, 3159349835031),(1, 1, -5792776725895),(0, 1, -5792913185308)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,108,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,48,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 9630726764465173330269354704535261975814904840915661539407754481461454563860644119198500759277942632776096265019435863903995810544035229417212052865210424073511268629349720043682214571508427777935653870236592124621145623033491936416895534039921536754689760033011825100224962544730393570009577534359456269619116223488075461388871429345219168716196486936947507474902739927686134393787139575178526761466871736435565032593978796162598720688815397167426996529441902637646818384666173250562898297550544669494714449724975588948914070054323487943721587082776415050503547472463572392083109129445780162426733866230980627)] 14 1059715681385756886513365957161862943293315073)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 8, 106387973491883041655491121690919374765332678081552988046441156206105707742167238030434397421224453308405673640295132823278169424038077915175326830592868010298611579131854781096589313560255470903919976741658961092591088722906925290176968524632832409052244322952634658835)] 1 95),(Sparse.frame 127 [(2251799813685248, 18, 9630726764465173330269354704535261975814904840915661539407754481461454563860644119198500759277942632776096265019435863903995810544035229417212052865210424073511268629349720043682214571508427777935653870236592124621145623033491936416895534039921536754689760033011825100224962544730393570009577534359456269619116223488075461388871429345219168716196486936947507474902739927686134393787139575178526761466871736435565032593978796162598720688815397167426996529441902637646818384666173250562898297550544669494714449724975588948914070054323487943721587082776415050503547472463572392083109129445780162426733866230980627)] 7 7012610131685755910167)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07008

namespace NOTTKernel.R07008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07008
