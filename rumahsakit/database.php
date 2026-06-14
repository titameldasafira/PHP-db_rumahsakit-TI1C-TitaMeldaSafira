<?php

class Database {
    // Properti untuk menyimpan konfigurasi database
    private $host = "localhost";
    private $username = "root"; // Sesuaikan jika menggunakan username lain
    private $password = "";     // Kosongkan jika menggunakan XAMPP/default, isi jika ada password
    private $database = "db_rumahsakit";
    
    // Properti untuk menyimpan objek koneksi
    public $conn;

    // Constructor akan otomatis dijalankan saat class di-instansiasi
    public function __construct() {
        // Melakukan koneksi ke database
        $this->conn = new mysqli($this->host, $this->username, $this->password, $this->database);

        // Mengecek apakah ada error saat koneksi
        if ($this->conn->connect_error) {
            // Jika gagal, matikan proses dan tampilkan pesan error
            die("Koneksi gagal: " . $this->conn->connect_error);
        } else {
            // Jika berhasil, tampilkan pesan sukses
            echo "Sukses! Berhasil terhubung ke basis data: <b>" . $this->database . "</b>";
        }
    }
}

// Melakukan instansiasi (membuat objek) dari class Database
// Saat baris ini dijalankan, __construct() akan otomatis tereksekusi
$db = new Database();

?>