<div class="row">
    <div class="col-12">
        <h3 class="mt-4 mb-3">Danh sách liên hệ từ khách hàng</h3>
        
        <table class="table table-bordered table-hover bg-white shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Họ tên</th>
                    <th>Email</th>
                    <th>Nội dung tin nhắn</th>
                    <th>Ngày gửi</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <?php 
                if(isset($list_lienhe) && count($list_lienhe) > 0){
                    foreach ($list_lienhe as $lh) {
                        extract($lh);
                        $xoa_lienhe = "index.php?adm=xoa_lienhe&id=".$id_lienhe;
                ?>
                    <tr>
                        <td><?= $id_lienhe ?></td>
                        <td><strong><?= $name ?></strong></td>
                        <td><?= $email ?></td>
                        <td><?= $message ?></td>
                        <td><?= $created_at ?? 'Mới' ?></td>
                        <td>
                            <a href="<?= $xoa_lienhe ?>" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xóa tin nhắn này?')">Xóa</a>
                        </td>
                    </tr>
                <?php 
                    }
                } else {
                ?>
                    <tr>
                        <td colspan="6" class="text-center text-muted">Chưa có liên hệ nào.</td>
                    </tr>
                <?php } ?>
            </tbody>
        </table>
    </div>
</div>