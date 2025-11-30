package siasat.model;

public class Nilai {
    private String nim;
    private String semester;
    private String kodeMk;
    private String namaMk;
    private int sks;
    private String nilai;    // mis. "A", "B+", atau angka
    private double bobot;    // mis. 4.0, 3.5

    public Nilai() {}

    public String getNim() {
        return nim;
    }

    public void setNim(String nim) {
        this.nim = nim;
    }

    public String getSemester() {
        return semester;
    }

    public void setSemester(String semester) {
        this.semester = semester;
    }

    public String getKodeMk() {
        return kodeMk;
    }

    public void setKodeMk(String kodeMk) {
        this.kodeMk = kodeMk;
    }

    public String getNamaMk() {
        return namaMk;
    }

    public void setNamaMk(String namaMk) {
        this.namaMk = namaMk;
    }

    public int getSks() {
        return sks;
    }

    public void setSks(int sks) {
        this.sks = sks;
    }

    public String getNilai() {
        return nilai;
    }

    public void setNilai(String nilai) {
        this.nilai = nilai;
    }

    public double getBobot() {
        return bobot;
    }

    public void setBobot(double bobot) {
        this.bobot = bobot;
    }

    @Override
    public String toString() {
        return "Nilai{" +
                "nim='" + nim + '\'' +
                ", semester='" + semester + '\'' +
                ", kodeMk='" + kodeMk + '\'' +
                ", namaMk='" + namaMk + '\'' +
                ", sks=" + sks +
                ", nilai='" + nilai + '\'' +
                ", bobot=" + bobot +
                '}';
    }
}
