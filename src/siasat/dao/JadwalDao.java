package siasat.dao;

import siasat.config.DBConnection;
import siasat.model.Jadwal;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JadwalDao {

    public List<Jadwal> findByNim(String nim) throws SQLException {
        List<Jadwal> list = new ArrayList<>();
        String sql = """
            SELECT j.id_jadwal,
                   mk.kode_matkul,
                   mk.nama_matkul,
                   mk.sks,
                   k.kode_kelas,
                   d.nidn AS kode_dosen,
                   d.nama AS nama_dosen,
                   j.hari,
                   CONCAT(TIME_FORMAT(j.jam_mulai, '%H:%i'), ' - ', TIME_FORMAT(j.jam_selesai, '%H:%i')) AS jam,
                   j.ruangan
            FROM jadwal j
            JOIN kelas k       ON j.id_kelas = k.id_kelas
            JOIN mata_kuliah mk ON k.id_matkul = mk.id_matkul
            LEFT JOIN dosen d  ON k.nidn_dosen = d.nidn
            JOIN krs kr        ON kr.id_kelas = k.id_kelas
            WHERE kr.nim = ?
            ORDER BY j.hari, j.jam_mulai
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nim);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Jadwal j = new Jadwal();
                    j.setIdJadwal(rs.getInt("id_jadwal"));
                    j.setKodeMk(rs.getString("kode_matkul"));
                    j.setNamaMk(rs.getString("nama_matkul"));
                    j.setSks(rs.getInt("sks"));
                    j.setKelas(rs.getString("kode_kelas"));
                    j.setKodeDosen(rs.getString("kode_dosen"));
                    j.setNamaDosen(rs.getString("nama_dosen"));
                    j.setHari(rs.getString("hari"));
                    j.setJam(rs.getString("jam"));
                    j.setRuang(rs.getString("ruangan"));
                    list.add(j);
                }
            }
        }
        return list;
    }
}
