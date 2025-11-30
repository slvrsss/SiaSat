package siasat.ui.panels;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.JTableHeader;
import javax.swing.table.TableCellRenderer;
import java.awt.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Panel Jadwal Mengajar untuk DOSEN
 * Tombol "Absen" di kolom Aksi hanya menampilkan dialog sukses
 * (bisa diganti nanti untuk membuka PresensiDosenPanel).
 */
public class JadwalMengajarPanel extends JPanel {

    private final String nidn;   // user dosen
    private JTable table;
    private DefaultTableModel model;

    public JadwalMengajarPanel(String nidn) {
        this.nidn = nidn;
        setLayout(new BorderLayout());
        setBackground(Color.WHITE);
        initUI();
        loadData();
    }

    private void initUI() {
        // ===== HEADER =====
        JPanel top = new JPanel(new BorderLayout());
        top.setBackground(Color.WHITE);

        JLabel title = new JLabel("Jadwal Mengajar");
        title.setFont(new Font("SansSerif", Font.BOLD, 22));
        title.setBorder(BorderFactory.createEmptyBorder(20, 25, 0, 0));

        JLabel sub = new JLabel("Semester Ganjil 2025/2026");
        sub.setFont(new Font("SansSerif", Font.PLAIN, 14));
        sub.setBorder(BorderFactory.createEmptyBorder(5, 25, 15, 0));

        top.add(title, BorderLayout.NORTH);
        top.add(sub, BorderLayout.CENTER);
        add(top, BorderLayout.NORTH);

        // ===== TABEL =====
        String[] cols = {"No", "Kode", "Matakuliah", "SKS", "Kelas", "Jadwal", "Aksi"};
        model = new DefaultTableModel(cols, 0) {
            @Override
            public boolean isCellEditable(int row, int column) {
                // hanya kolom aksi yg bisa diklik
                return column == 6;
            }
        };

        table = new JTable(model);
        table.setRowHeight(26);

        JTableHeader th = table.getTableHeader();
        th.setBackground(new Color(0, 193, 171));
        th.setForeground(Color.WHITE);
        th.setFont(th.getFont().deriveFont(Font.BOLD));

        // kolom Aksi pakai renderer & editor tombol
        table.getColumnModel().getColumn(6).setCellRenderer(new AbsenButtonRenderer());
        table.getColumnModel().getColumn(6)
                .setCellEditor(new AbsenButtonEditor(new JCheckBox()));

        JScrollPane sp = new JScrollPane(table);
        sp.setBorder(BorderFactory.createEmptyBorder(0, 25, 25, 25));
        add(sp, BorderLayout.CENTER);
    }

    private void loadData() {
        // TODO: ganti dengan query DB berdasarkan nidn
        // Untuk sementara kita pakai data dummy agar UI jalan.
        List<Object[]> dummy = new ArrayList<>();
        dummy.add(new Object[]{1, "MU110H", "Kewirausahaan H", 3, "A103", "Jumat 16-19", "Absen"});
        dummy.add(new Object[]{2, "TC212G", "Pemrograman Berorientasi Objek A", 4, "FTI300", "Senin 10-13", "Absen"});
        dummy.add(new Object[]{3, "MU110H", "Ast Pemrograman Web G", 4, "FTI403", "Senin 15-17", "Absen"});
        dummy.add(new Object[]{4, "MU110H", "Pemrograman Web G", 4, "FTI455", "Rabu 16-18", "Absen"});
        dummy.add(new Object[]{5, "MU111B", "Pancasila B", 3, "F103", "Kamis 07-09", "Absen"});

        model.setRowCount(0);
        for (Object[] row : dummy) {
            model.addRow(row);
        }
    }

    // ======================= RENDERER =======================

    /** Tombol hijau "Absen" di tabel (hanya tampilan) */
    class AbsenButtonRenderer extends JButton implements TableCellRenderer {

        public AbsenButtonRenderer() {
            setOpaque(true);
            setForeground(Color.WHITE);
            setBorder(BorderFactory.createEmptyBorder(2, 10, 2, 10));
            setFont(new Font("SansSerif", Font.PLAIN, 12));
        }

        @Override
        public Component getTableCellRendererComponent(JTable table, Object value,
                                                       boolean isSelected, boolean hasFocus,
                                                       int row, int column) {
            String text = (value == null) ? "" : value.toString();
            setText(text);
            setBackground(new Color(0, 193, 171));
            return this;
        }
    }

    // ======================== EDITOR ========================

    /** Editor tombol "Absen" (menangani klik) */
    class AbsenButtonEditor extends DefaultCellEditor {

        private final JButton button;
        private JTable tableRef;
        private int row;
        private String label;
        private boolean clicked;

        public AbsenButtonEditor(JCheckBox checkBox) {
            super(checkBox);
            button = new JButton();
            button.setOpaque(true);
            button.setForeground(Color.WHITE);
            button.setBorder(BorderFactory.createEmptyBorder(2, 10, 2, 10));
            button.setFont(new Font("SansSerif", Font.PLAIN, 12));
            button.setBackground(new Color(0, 193, 171));
            button.addActionListener(e -> fireEditingStopped());
        }

        @Override
        public Component getTableCellEditorComponent(JTable table, Object value,
                                                     boolean isSelected, int row, int column) {
            this.tableRef = table;
            this.row = row;
            label = (value == null) ? "" : value.toString();
            button.setText(label);
            clicked = true;
            return button;
        }

        @Override
        public Object getCellEditorValue() {
            if (clicked) {
                String kode = tableRef.getValueAt(row, 1).toString();
                String nama = tableRef.getValueAt(row, 2).toString();

                // TODO: ganti dengan buka PresensiDosenPanel jika sudah ada
                JOptionPane.showMessageDialog(button,
                        "Membuka presensi untuk " + kode + " - " + nama,
                        "Absen", JOptionPane.INFORMATION_MESSAGE);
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
}
