import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013242113375,[],[[109313862392300000,4,3,4],[43129871579620000,7,4,5],[2825423243250000000,1,6],[26793298591610000000,1,7],[1635312562972000000000,5,5,7],[16552641720000000,1,0],[16552641720000000,1,1],[16552641720000000,1,2],[16552641720000000,1,3],[16552641720000000,1,4],[16552641720000000,1,5]]⟩
def wire : List Int := (([8,2,-25626855543855,25,0,0,0,2971803768516,0,0,1,1,0,3049728996166,0,1,0,-77925227650,2,1,1,2970148504344,0,1,0,1655264172,3,2,1,5755379253078,0,2,2,-5570461497468,1,-5411300513824,5,2,1,3048073731994,0,1,1,3310528344,7,3,1,5833304480728] ++ ([0,2,5,-8355692246202,3,-233775682950,9,2,1,1875354616250,0,1,1,2348748759832,11,3,1,4581004873162,0,2,9,-8116950770736,3,3523123139748,13,3,1,1873699352078,0,2,9,4965792516,5,3523123139748,15,4,1,4658930100812,0,3,13,-11140922994936,11,-311700910600,7,4697497519664,23,4] ++ [1,1460227232584,0,1,7,17492308992576,31,5,1,285852852668,0,2,23,5871871899580,15,21865386240720,35,3,1,6796086020924,0,1,3,-3122120303538,39,4,1,6874011248574,0,2,35,-311700910600,7,-4162827071384,43,4,1,5621711641008,0,2,35,4697497519664,11,-4162827071384,47,5,1,5699636868658])) ++ ([0,3,43,-389626138250,39,5871871899580,15,-5203533839230,55,5,1,2500934000430,0,2,39,21865386240720,23,-5203533839230,63,6,1,1326559620514,0,3,55,7046246279496,47,26238463488864,31,-6244240607076,79,5,1,4376387776487,0,1,15,1412711621625,95,6,1,3310528343,0,2,79,26238463488864,31,1695253945950] ++ ([111,6,1,5417094544333,0,2,79,-6244240607076,47,1695253945950,127,7,1,1044017296189,0,3,111,30611540737008,95,-7284947374922,63,1977796270275,183,6,1,1456916704241,0,1,55,6264103777134,191,7,1,282542324325,0,2,183,8220620659412,63,7308121073323,255,8,1,0,0,2,191,2260338594600] ++ [127,8352138369512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255],25,255,-25626855543855,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2971803768516,0,15762697511022,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,3049728996166,0,15840622738672,[(0, -77925227650)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2970148504344,0,20322388652278,[(0, 1655264172)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,5755379253078,0,25892850149746,[(2, -5570461497468),(1, -5411300513824)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3048073731994,0,17010031326072,[(1, 3310528344)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5833304480728,0,26126625832696,[(5, -8355692246202),(3, -233775682950)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1875354616250,0,13491873978840,[(1, 2348748759832)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4581004873162,0,24316130270660,[(9, -8116950770736),(3, 3523123139748)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1873699352078,0,13486908186324,[(9, 4965792516),(5, 3523123139748)],[13,15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4658930100812,0,24627831181260,[(13, -11140922994936),(11, -311700910600),(7, 4697497519664)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1460227232584,0,8634316840120,[(7, 17492308992576)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,285852852668,0,2762444940540,[(23, 5871871899580),(15, 21865386240720)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,6796086020924,0,38168391277539,[(3, -3122120303538)],[35,39,43,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6874011248574,0,38480092188139,[(35, -311700910600),(7, -4162827071384)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5621711641008,0,35417297018537,[(35, 4697497519664),(11, -4162827071384)],[43,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5699636868658,0,35806923156787,[(43, -389626138250),(39, 5871871899580),(15, -5203533839230)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2500934000430,0,16614705947419,[(39, 21865386240720),(23, -5203533839230)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1326559620514,0,9568459667923,[(55, 7046246279496),(47, 26238463488864),(31, -6244240607076)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4376387776487,0,27305654483454,[(15, 1412711621625)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3310528343,0,1067190994590,[(79, 26238463488864),(31, 1695253945950)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5417094544333,0,38963679106520,[(79, -6244240607076),(47, 1695253945950)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1044017296189,0,8352138369512,[(111, 30611540737008),(95, -7284947374922),(63, 1977796270275)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨22,1456916704241,0,10480959254012,[(55, 6264103777134)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,282542324325,0,2260338594600,[(183, 8220620659412),(63, 7308121073323)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 2260338594600),(127, 8352138369512)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(24, 127, 153140808306647),(23, 45, -91428857382410),(22, 8, -79034693659684),(21, 82, -542020917367927),(20, 26, -835704587732894),(19, 19, -88421241962925),(18, 8, -226927112995386),(17, 37, -348559608710973),(16, 8, -129147523876756),(15, 18, -589338120908000),(14, 5, -158387949409773),(13, 5, -178504323622651),(12, 2, -68555983669556),(11, 11, -90049630283901),(10, 3, -44359529940015),(9, 8, -238228805968386),(8, 2, -45529413322570),(7, 3, -86738479565393),(6, 1, -23356032011673),(5, 3, -96836456917743),(4, 1, -25701470243161),(3, 2, -62311743062480),(2, 1, -25625200279683),(1, 1, -25704780771505),(0, 1, -25626855543855)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨9,11,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04436

namespace NOTTKernel.R04436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04436
