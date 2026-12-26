import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,13,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000676520545,[],[[272874732794700000,0,1,2],[122036365543500000,0,2,3],[236397204806100000,0,3,4],[206256304276400000,0,5,6],[141430680660600000,0,6,7],[210047119188000000,27,8688],[845650680000000,1,0],[845650680000000,1,1],[845650680000000,1,2],[845650680000000,1,3],[845650680000000,1,4],[845650680000000,1,5],[845650680000000,1,6],[845650680000000,1,7]]⟩
def wire : List Int := (([8,6,-5095761068222,21,0,0,0,210723639732,-1260282715128,0,1,1,0,210639074664,-1260282715128,1,0,84565068,2,1,1,210639074664,0,1,0,84565068,3,2,1,210554509596,0,2,2,169130136,1,169130136,5,2,1,210554509596,-1260282715128,1,1,2728916458083,7,3,1,210469944528] ++ [0,2,5,253695204,3,253695204,9,2,1,210554509596,-1260282715128,1,1,1220532785571,11,3,1,210469944528,0,2,9,253695204,3,1220617350639,13,3,1,210469944528,-1260282715128,2,9,2729001023151,5,253695204,15,4,1,210385379460,0,3,13,338260272,11,338260272,7,338260272,23,4]) ++ ([1,210385379460,0,1,7,2364310308333,31,5,1,210300814392,0,2,23,422825340,15,422825340,55,5,1,210300814392,0,1,23,422825340,63,6,1,210216249324,0,2,55,507390408,31,507390408,77,4,1,210385379460,-1260282715128,1,13,2062901303036,79,5,1,210300814392,0,2] ++ ([77,422825340,15,2062985868104,95,6,1,210216249324,0,2,79,507390408,31,2063070433172,127,7,1,210131684256,0,2,95,591955476,63,591955476,183,6,1,169130136,0,1,55,2675096912142,191,7,1,84565068,0,2,183,591955476,63,2885228596398,255,8,1,0,0,2] ++ [191,676520544,127,1681053474048])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,183,191,255],21,255,-5095761068222,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,210723639732,-1260282715128,1683421295952,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,183,191,255]⟩] [⟨1,210639074664,-1260282715128,1683336730884,[(0, 84565068)],[1,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,210639074664,0,1683336730884,[(0, 84565068)],[2,3,7,11,15,23,31,55,63,79,95,127,183,191,255]⟩] [⟨3,210554509596,0,1683167600748,[(2, 169130136),(1, 169130136)],[3,7,11,15,23,31,55,63,79,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,210554509596,-1260282715128,1683167600748,[(1, 2728916458083)],[5,7,13,15,23,31,55,63,77,79,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,210469944528,0,1682913905544,[(5, 253695204),(3, 253695204)],[7,15,23,31,55,63,79,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,210554509596,-1260282715128,1683167600748,[(1, 1220532785571)],[9,11,13,15,31,63,77,79,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,210469944528,0,1682913905544,[(9, 253695204),(3, 1220617350639)],[11,15,31,63,79,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,210469944528,-1260282715128,1682913905544,[(9, 2729001023151),(5, 253695204)],[13,15,31,63,77,79,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,210385379460,0,1682575645272,[(13, 338260272),(11, 338260272),(7, 338260272)],[15,31,63,79,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,210385379460,0,1682575645272,[(7, 2364310308333)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,210300814392,0,1682152819932,[(23, 422825340),(15, 422825340)],[31,63,95,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,210300814392,0,1682152819932,[(23, 422825340)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,210216249324,0,1681645429524,[(55, 507390408),(31, 507390408)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨14,210385379460,-1260282715128,1682575645272,[(13, 2062901303036)],[77,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,210300814392,0,1682152819932,[(77, 422825340),(15, 2062985868104)],[79,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,210216249324,0,1681645429524,[(79, 507390408),(31, 2063070433172)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,210131684256,0,1681053474048,[(95, 591955476),(63, 591955476)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,169130136,0,1268476020,[(55, 2675096912142)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,84565068,0,676520544,[(183, 591955476),(63, 2885228596398)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 676520544),(127, 1681053474048)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,183,191]⟩
def initial : Sparse.Cells := [(20, 52, 3587054634979),(19, 17, 4350683372675),(18, 3, 2562476431950),(17, 35, -59612001178624),(16, 21, -21025950345009),(15, 10, -10573740577470),(14, 2, -1907411868483),(13, 14, -38606769275275),(12, 3, -5462814304476),(11, 11, -33151058436511),(10, 3, -5464082780496),(9, 8, -27691626734755),(8, 2, -6033214474555),(7, 3, -11624670067137),(6, 1, -5135426432711),(5, 3, -12557013705495),(4, 1, -3627042760199),(3, 2, -10191014746036),(2, 1, -5095676503154),(1, 1, -6355959218282),(0, 1, -6356043783350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [189]
def batchB000 : List Choice := [⟨2,194,(HAppend.hAppend [] (HAppend.hAppend hB000P00000_2 []))⟩]
def batchB001 : List Choice := [⟨3,95,[]⟩]
def batchB002 : List Choice := [⟨5,53,[]⟩,⟨7,23,[]⟩]
def batchB004 : List Choice := [⟨9,68,[67]⟩,⟨11,26,[]⟩]
def batchB006 : List Choice := [⟨13,17,[]⟩,⟨15,10,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 14234456467157330526877889959059619291850552430138203367252033290159340731828918120149487744920140719772359779077202459766449240664461512641453980698262201349044033690936018817770675226589761319228349648442275170092752571281359705856673357174309947578689235001424986001053006883950693372981036429636295217379970484297426376878123148707262669296408007675299980651908708727526395499605632867908589843799439997818759362898587022704693526975413683539345298722664403389821140226371586546212453972861870100)] 12 337747278071463412160785733072770308098)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 882034715213992115025598881266961345960161822976178308572506411965483656639199173706704681342173160982955531649038375916502971437331979121947562289966632387487924939511690566289627451701203593652224489114505385062476357170980927178897939317755157722303042369036231101355557319397804465722517598898350277500611366976592935502277652028337593661968358968592956413639142814315653964554050306686637663487827988)] 5 1108780297271311),(Sparse.frame 126 [(2251799813685248, 14, 95156653316906738419953915363571861708847085272604128391551005851114201541890154336944370658170269273804693134606057375846612752832581789355784434901583662314924014164322875716484288989399271609926608369711916015927041170695850459148018186318573411314874000151091907155087135256025995884267998776905975278332338953377008871884264762058465104183432737436250110476046489239586194234032590124902139822091619461875713330882053966544096277445112778594319844059048868043500085268)] 6 2270782048811644939),(Sparse.frame 127 [(1125899906842624, 15, 14234456467157330526877889959059619291850552430138203367252033290159340731828918120149487744920140719772359779077202459766449240664461512641453980698262201349044033690936018817770675226589761319228349648442275170092752571281359705856673357174309947578689235001424986001053006883950693372981036429636295217379970484297426376878123148707262669296408007675299980651908708727526395499605632867908589843799439997818759362898587022704693526975413683539345298722664403389821140226371586546212453972861870100)] 10 80525226133218625106998856800263)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 14234456467157330526877889959059619291850552430138203367252033290159340731828918120149487744920140719772359779077202459766449240664461512641453980698262201349044033690936018817770675226589761319228349648442275170092752571281359705856673357174309947578689235001424986001053006883950693372981036429636295217379970484297426376878123148707262669296408007675299980651908708727526395499605632867908589843799439997818759362898587022704693526975413683539345298722664403389821140226371586546212453972861870100)] 2 260191)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 194 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R06401

namespace NOTTKernel.R06401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,13,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06401
