<?php
// Nama File: dokter.php

// Menyertakan file database.php agar bisa diwarisi kodenya
require_once 'database.php';

// Kelas Dokter mewarisi (extends) kelas Database
class Dokter extends Database {
    
    // Method untuk mengambil dan menampilkan semua data dokter
    public function tampilkanSemuaDokter() {
        // Query SQL untuk mengambil seluruh data dari tabel dokter
        $sql = "SELECT id_dokter, nama, spesialisasi FROM dokter";
        
        // Mengeksekusi query menggunakan properti $conn yang diwarisi dari kelas Database
        $result = $this->conn->query($sql);

        // Memeriksa apakah ada data di dalam tabel
        if ($result->num_rows > 0) {
            echo "<h2>Data Dokter Rumah Sakit</h2>";
            echo "<table border='1' cellpadding='10' cellspacing='0'>";
            echo "<tr bgcolor='#dd14a1'>
                    <th>ID Dokter</th>
                    <th>Nama Dokter</th>
                    <th>Spesialisasi</th>
                  </tr>";
            
            // Melakukan perulangan (looping) untuk menampilkan setiap baris data
            while ($row = $result->fetch_assoc()) {
                echo "<tr>";
                echo "<td>" . $row['id_dokter'] . "</td>";
                echo "<td>" . $row['nama'] . "</td>";
                echo "<td>" . $row['spesialisasi'] . "</td>";
                echo "</tr>";
            }
            
            echo "</table>";
        } else {
            echo "<br>Tidak ada data dokter ditemukan.";
        }
    }
}

// --- CARA MENJALANKANNYA ---
// Instansiasi objek dari kelas Dokter
$dokterBaru = new Dokter();

// Memanggil method untuk menampilkan tabel data dokter ke layar browser
$dokterBaru->tampilkanSemuaDokter();
?>