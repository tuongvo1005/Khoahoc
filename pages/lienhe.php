<main>
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                
                <?php if(isset($thongbao) && $thongbao != ""): ?>
                    <div class="alert alert-success text-center">
                        <?= $thongbao ?>
                    </div>
                <?php endif; ?>

                <form action="index.php?action=lienhe" method="POST" class="p-4 shadow rounded bg-white">
                    <h2 class="text-center mb-4">Liên hệ</h2>

                    <div class="mb-3">
                        <label class="form-label">Họ tên</label>
                        <input type="text" class="form-control" name="name" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" name="email" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Nội dung</label>
                        <textarea class="form-control" name="message" rows="5" required></textarea>
                    </div>

                    <div class="text-center">
                        <button type="submit" name="btn_gui" class="btn btn-primary px-5">Gửi</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>