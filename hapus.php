<?php
include 'koneksi.php';

$id = $_GET['id'];
$query = "DELETE FROM pasien WHERE id_pasien='$id'";
mysqli_query($koneksi, $query);

header("location: index.php");
?>