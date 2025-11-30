package siasat.ui.panels;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.JTableHeader;
import javax.swing.table.TableCellRenderer;
import java.awt.*;
import java.util.List;

import siasat.dao.JadwalDao;
import siasat.model.Jadwal;
import siasat.ui.MainFrame;

public class JadwalPanel extends JPanel {
    private final String nim;
    private final String role;
    private JTable table;
    private DefaultTableModel model;
    private List<Jadwal> jadwalList;

    public JadwalPanel(String nim, String role) {
        this.nim = nim;
        this.role = role;
        setLayout(new BorderLayout());
        setBackground(Color.WHITE);
        initUI();
    }

    private void initUI() {
        // ====== HEADER ======
        JPanel top = new JPanel(new BorderLayout());
        top.setBackground(Color.WHITE);

        JLabel title = new JLabel("Jadwal kuliah");
        title.setFont(new Font("SansSerif", Font.BOLD, 22));
        title.setBorder(BorderFactory.createEmptyBorder(20, 25, 0, 0));

        JLabel sub = new JLabel("Semester Ganjil 2025/2026");
        sub.setFont(new Font("SansSerif", Font.PLAIN, 14));
        sub.setBorder(BorderFactory.createEmptyBorder(5, 25, 15, 0));

        top.add(title, BorderLayout.NORTH);
        top.add(sub, BorderLayout.CENTER);
        add(top, BorderLayout.NORTH);

        // ====== TABEL ======
        String[] cols = {"No","Kode","Matakuliah","SKS","Kelas","Jadwal","Dosen","Aksi"};
        model = new DefaultTableModel(cols, 0) {
            @Override public boolean isCellEditable(int r, int c) {
                // hanya kolom Aksi yang bisa diklik (tombol Absen)
                return c == 7;
            }
        };

        table = new JTable(model);
        table.setRowHeight(26);

        JTableHeader th = table.getTableHeader();
        th.setBackground(new Color(0,193,171));
        th.setForeground(Color.WHITE);
        th.setFont(th.getFont().deriveFont(Font.BOLD));

        // kolom Aksi -> tombol "Absen"
        table.getColumnModel().getColumn(7).setCellRenderer(new AbsenButtonRenderer());
        table.getColumnModel().getColumn(7)
                .setCellEditor(new AbsenButtonEditor(new JCheckBox()));

        JScrollPane sp = new JScrollPane(table);
        sp.setBorder(BorderFactory.createEmptyBorder(0, 25, 25, 25));
        add(sp, BorderLayout.CENTER);

        // load data dari DB
        SwingUtilities.invokeLater(this::loadData);
    }

    private void loadData() {
        try {
            JadwalDao dao = new JadwalDao();
            if ("MAHASISWA".equalsIgnoreCase(role)) {
                jadwalList = dao.findByNim(nim);
            } else {
                jadwalList = dao.findByNim(nim); // sementara sama
            }

            model.setRowCount(0);
            int no = 1;
            for (Jadwal j : jadwalList) {
                String jadwalText =
                        (j.getHari() != null ? j.getHari() : "") + " " +
                        (j.getJam() != null ? j.getJam() : "");
                model.addRow(new Object[]{
                        no++,
                        j.getKodeMk(),
                        j.getNamaMk(),
                        j.getSks(),
                        j.getKelas(),
                        jadwalText,
                        j.getNamaDosen(),
                        "Absen"
                });
            }

            if (model.getRowCount() == 0) {
                JOptionPane.showMessageDialog(this,
                        "Belum ada KRS untuk NIM ini.",
                        "Info", JOptionPane.INFORMATION_MESSAGE);
            }

        } catch (Exception ex) {
            ex.printStackTrace();
            JOptionPane.showMessageDialog(this,
                    "Gagal memuat jadwal: " + ex.getMessage(),
                    "Error", JOptionPane.ERROR_MESSAGE);
        }
    }

    // ====== Renderer tombol Absen ======
    class AbsenButtonRenderer extends JButton implements TableCellRenderer {
        public AbsenButtonRenderer() {
            setOpaque(true);
            setBackground(new Color(0,193,171));
            setForeground(Color.WHITE);
            setBorder(BorderFactory.createEmptyBorder(2,6,2,6));
            setFont(new Font("SansSerif", Font.PLAIN, 12));
        }

        @Override
        public Component getTableCellRendererComponent(JTable table, Object value,
                                                       boolean isSelected, boolean hasFocus,
                                                       int row, int column) {
            setText(value == null ? "" : value.toString());
            return this;
        }
    }

    // ====== Editor tombol Absen (aksi klik) ======
    class AbsenButtonEditor extends DefaultCellEditor {
        private final JButton button;
        private String label;
        private boolean clicked;
        private int row;

        public AbsenButtonEditor(JCheckBox checkBox) {
            super(checkBox);
            button = new JButton();
            button.setOpaque(true);
            button.setBackground(new Color(0,193,171));
            button.setForeground(Color.WHITE);
            button.setBorder(BorderFactory.createEmptyBorder(2,6,2,6));
            button.setFont(new Font("SansSerif", Font.PLAIN, 12));
            button.addActionListener(e -> fireEditingStopped());
        }

        @Override
        public Component getTableCellEditorComponent(JTable table, Object value,
                                                     boolean isSelected, int row, int column) {
            label = value == null ? "" : value.toString();
            button.setText(label);
            clicked = true;
            this.row = row;
            return button;
        }

        @Override
        public Object getCellEditorValue() {
            if (clicked) {
                // buka panel Presensi untuk jadwal ini
                if (jadwalList != null && row >= 0 && row < jadwalList.size()) {
                    Jadwal j = jadwalList.get(row);
                    openPresensiPanel(j);
                }
            }
            clicked = false;
            return label;
        }

        @Override
        public boolean stopCellEditing() {
            clicked = false;
            return super.stopCellEditing();
        }
    }

    private void openPresensiPanel(Jadwal j) {
        // cari MainFrame sebagai window induk
        java.awt.Window w = SwingUtilities.getWindowAncestor(this);
        if (w instanceof MainFrame mf) {
            mf.setTitle("SiaSat - MAHASISWA - " + nim + " - Presensi");
            mf.showPanel(new PresensiPanel(j));
        } else {
            // fallback: buka frame baru kalau bukan di dalam MainFrame
            JFrame f = new JFrame("Presensi");
            f.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
            f.setSize(1000, 700);
            f.setLocationRelativeTo(null);
            f.setContentPane(new PresensiPanel(j));
            f.setVisible(true);
        }
    }
}
