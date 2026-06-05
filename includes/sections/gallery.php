<!-- Gallery Section -->
    <section id="gallery" class="gallery">
        <div class="container">
            <h2 class="section-title" data-aos="fade-up">Moments at Lunu Ambula</h2>
            <p class="section-subtitle" data-aos="fade-up" data-aos-delay="100">Step inside our kitchen and dining spaces</p>
            
            <div class="gallery-grid">
                <?php
                global $pdo;
                if(isset($pdo)){
                    $stmt = $pdo->query("SELECT * FROM gallery_images ORDER BY id ASC");
                    while ($image = $stmt->fetch()) {
                        echo '<div class="gallery-item" data-aos="zoom-in" data-aos-delay="' . htmlspecialchars($image->delay) . '">';
                        echo '    <img src="' . htmlspecialchars($image->image_path) . '" alt="' . htmlspecialchars($image->alt_text) . '">';
                        echo '    <div class="gallery-overlay">';
                        echo '        <i class="fa-solid fa-magnifying-glass-plus"></i>';
                        echo '    </div>';
                        echo '</div>';
                    }
                }
                ?>
            </div>
        </div>
    </section>