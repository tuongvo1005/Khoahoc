<?php
function insert_lienhe($name, $email, $message) {
    $sql = "INSERT INTO lienhe(name, email, message) VALUES(?, ?, ?)";
    pdo_execute($sql, [$name, $email, $message]);
}

function load_all_lienhe() {
    $sql = "SELECT * FROM lienhe ORDER BY id_lienhe DESC";
    return pdo_query($sql);
}
function delete_lienhe($id) {
    $sql = "DELETE FROM lienhe WHERE id_lienhe = ?";
    pdo_execute($sql, [$id]);
}
?>