package kr.or.kosa;

import java.sql.*;

public class EmpDao {
    private String url = "jdbc:oracle:thin:@localhost:1521:XE";
    private String user = "scott";
    private String password = "tiger";

    public Emp getEmpByNo(int empno) {
        Emp emp = null;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection(url, user, password);
            
            String sql = "SELECT empno, ename FROM emp WHERE empno = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, empno);
            rs = pstmt.executeQuery();

            if(rs.next()) {
                emp = new Emp();
                emp.setEmpno(rs.getInt("empno"));
                emp.setEname(rs.getString("ename"));
            }
        } catch(Exception e) {
            e.printStackTrace();
        } finally {
            try { if(rs!=null) rs.close(); } catch(Exception e) {}
            try { if(pstmt!=null) pstmt.close(); } catch(Exception e) {}
            try { if(conn!=null) conn.close(); } catch(Exception e) {}
        }
        return emp;
    }
}
