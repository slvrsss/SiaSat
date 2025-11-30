package siasat.model;

public class Jadwal {
    private int idJadwal;
    private String kodeMk;
    private String namaMk;
    private String kodeDosen;
    private String namaDosen;
    private String hari;
    private String jam;
    private String ruang;
    private int sks;
    private String kelas;

    public Jadwal() {}

    public Jadwal(int idJadwal, String kodeMk, String namaMk,
                  String kodeDosen, String namaDosen,
                  String hari, String jam, String ruang) {
        this.idJadwal = idJadwal;
        this.kodeMk = kodeMk;
        this.namaMk = namaMk;
        this.kodeDosen = kodeDosen;
        this.namaDosen = namaDosen;
        this.hari = hari;
        this.jam = jam;
        this.ruang = ruang;
    }

    // getter & setter
    public int getIdJadwal() { return idJadwal; }
    public void setIdJadwal(int idJadwal) { this.idJadwal = idJadwal; }

    public String getKodeMk() { return kodeMk; }
    public void setKodeMk(String kodeMk) { this.kodeMk = kodeMk; }

    public String getNamaMk() { return namaMk; }
    public void setNamaMk(String namaMk) { this.namaMk = namaMk; }

    public String getKodeDosen() { return kodeDosen; }
    public void setKodeDosen(String kodeDosen) { this.kodeDosen = kodeDosen; }

    public String getNamaDosen() { return namaDosen; }
    public void setNamaDosen(String namaDosen) { this.namaDosen = namaDosen; }

    public String getHari() { return hari; }
    public void setHari(String hari) { this.hari = hari; }

    public String getJam() { return jam; }
    public void setJam(String jam) { this.jam = jam; }

    public String getRuang() { return ruang; }
    public void setRuang(String ruang) { this.ruang = ruang; }

    public int getSks() { return sks; }
    public void setSks(int sks) { this.sks = sks; }

    public String getKelas() { return kelas; }
    public void setKelas(String kelas) { this.kelas = kelas; }
}
