<?php
// HÀM KẾT NỐI DATABASE (CHUẨN PDO)
function pdo_get_connection(){
    $servername = "localhost";
    $username = "root";
    $password = "";
    $dbname = "khoahoconl"; // Đảm bảo tên database của bạn chính xác

    try {
        $conn = new PDO("mysql:host=$servername;dbname=$dbname;charset=utf8", $username, $password);
        // Thiết lập chế độ báo lỗi (giúp hiện lỗi rõ ràng khi code sai)
        $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $conn;
    } catch(PDOException $e) {
        die("Lỗi kết nối: " . $e->getMessage());
    }
}

/**
 * Thực thi câu lệnh thao tác dữ liệu (INSERT, UPDATE, DELETE)
 * $sql: câu lệnh sql
 * $args: mảng giá trị cung cấp cho các tham số của $sql
 */
function pdo_execute($sql, $args = []){
    $conn = pdo_get_connection();
    try{
        $stmt = $conn->prepare($sql);
        $stmt->execute($args);
    }
    catch(PDOException $e){
        throw $e;
    }
    finally{
        unset($conn);
    }
}

/**
 * Thực thi câu lệnh truy vấn dữ liệu (SELECT) trả về NHIỀU dòng
 * $sql: câu lệnh sql
 * $args: mảng giá trị cung cấp cho các tham số của $sql
 */
function pdo_query($sql, $args = []){
    $conn = pdo_get_connection();
    try{
        $stmt = $conn->prepare($sql);
        $stmt->execute($args);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    catch(PDOException $e){
        throw $e;
    }
    finally{
        unset($conn);
    }
}

/**
 * Thực thi câu lệnh truy vấn dữ liệu (SELECT) trả về 1 dòng
 * $sql: câu lệnh sql
 * $args: mảng giá trị cung cấp cho các tham số của $sql
 */
function pdo_query_one($sql, $args = []){
    $conn = pdo_get_connection();
    try{
        $stmt = $conn->prepare($sql);
        $stmt->execute($args);
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }
    catch(PDOException $e){
        throw $e;
    }
    finally{
        unset($conn);
    }
}

/**
 * Thực thi câu lệnh truy vấn trả về 1 giá trị (VD: đếm số dòng)
 */
function pdo_query_value($sql, $args = []){
    $conn = pdo_get_connection();
    try{
        $stmt = $conn->prepare($sql);
        $stmt->execute($args);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return array_values($row)[0];
    }
    catch(PDOException $e){
        throw $e;
    }
    finally{
        unset($conn);
    }
}
?>