<?php
session_start();
$cfg = require __DIR__.'/../config.php';
try {
  $db = new PDO("mysql:host={$cfg['host']};dbname={$cfg['name']};charset=utf8mb4",$cfg['user'],$cfg['pass'],
    [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);
} catch (PDOException $ex) { exit('Database connection failed. Check config.php and import database/schema.sql.'); }

function e($s){ return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
function user(){ return $_SESSION['user'] ?? null; }
function need(...$roles){
  if(!user()){ header('Location: login.php'); exit; }
  if($roles && !in_array(user()['role'],$roles)){ http_response_code(403); exit('Access denied'); }
}
function csrf(){ $_SESSION['t'] = $_SESSION['t'] ?? bin2hex(random_bytes(16)); return '<input type="hidden" name="t" value="'.$_SESSION['t'].'">'; }
if($_SERVER['REQUEST_METHOD']==='POST' && !hash_equals($_SESSION['t'] ?? '', $_POST['t'] ?? '')) exit('Invalid security token. Go back and retry.');
function flash($m=null,$type='success'){
  if($m){ $_SESSION['f']=[$m,$type]; return; }
  $f=$_SESSION['f'] ?? null; unset($_SESSION['f']); return $f;
}
function badge($s){
  $c=['Pending'=>'warning text-dark','Confirmed'=>'primary','Completed'=>'success','Cancelled'=>'secondary'];
  return '<span class="badge bg-'.$c[$s].'">'.$s.'</span>';
}
function appts($where='1',$p=[],$limit=200){
  global $db;
  $st=$db->prepare("SELECT a.*, p.full_name pname, du.name dname, s.name sname
    FROM appointments a JOIN patients p ON p.id=a.patient_id
    JOIN doctors d ON d.id=a.doctor_id JOIN users du ON du.id=d.user_id
    JOIN specialties s ON s.id=d.specialty_id
    WHERE $where ORDER BY a.appt_date, a.appt_time LIMIT $limit");
  $st->execute($p); return $st->fetchAll();
}
// role-based filter for the appointment list
function scope(){
  $u=user();
  if($u['role']==='patient') return ['a.patient_id=?',[$u['pid']]];
  if($u['role']==='doctor')  return ['a.doctor_id=?',[$u['did']]];
  return ['1',[]];
}
