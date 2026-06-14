<?php
// Nama File: pasien.php

// Menyertakan file database.php agar bisa diwarisi kodenya
require_once 'database.php';

// Kelas Pasien mewarisi (extends) kelas Database
class Pasien extends Database {
    
    // Method untuk mengambil dan menampilkan semua data pasien
    public function tampilkanSemuaPasien() {
        // Query SQL untuk mengambil seluruh data dari tabel pasien
        // Catatan: Kolom 'usia' tidak dimasukkan karena sudah dihapus pada langkah sebelumnya
        $sql = "SELECT * FROM pasien";
        
        // Mengeksekusi query menggunakan properti $conn yang diwarisi dari kelas Database
        $result = $this->conn->query($sql);

        // Memeriksa apakah ada data di dalam tabel
        if ($result->num_rows > 0) {
            echo "<h2>Data Pasien Rumah Sakit</h2>";
            echo "<table border='1' cellpadding='10' cellspacing='0'>";
            echo "<tr>
                    <th>No. RM</th>
                    <th>Nama</th>
                    <th>Alamat</th>
                    <th>Jenis Kelamin</th>
                    <th>Jenis Layanan</th>
                    <th>Tanggal Lahir</th>
                  </tr>";
            
            // Melakukan perulangan (looping) untuk menampilkan setiap baris data
            while ($row = $result->fetch_assoc()) {
                echo "<tr>";
                echo "<td>" . $row['no_rm'] . "</td>";
                echo "<td>" . $row['nama'] . "</td>";
                echo "<td>" . $row['alamat'] . "</td>";
                echo "<td>" . ($row['jenis_kelamin'] == 'L' ? 'Laki-laki' : 'Perempuan') . "</td>";
                echo "<td>" . $row['jenis_layanan'] . "</td>";
                echo "<td>" . $row['tgl_lahir'] . "</td>";
                echo "</tr>";
            }
            
            echo "</table>";
        } else {
            echo "<br>Tidak ada data pasien ditemukan.";
        }
    }
}

// --- CARA MENJALANKANNYA ---
// Instansiasi objek dari kelas Pasien
$pasienBaru = new Pasien();

// Memanggil method untuk menampilkan tabel data pasien ke layar browser
$pasienBaru->tampilkanSemuaPasien();
?>