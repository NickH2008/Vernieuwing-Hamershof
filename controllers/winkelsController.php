<?php
class winkelsController
{
    private $db;
    public function __construct($router)
    {
        $router->get('/winkels', [$this, 'index']);
        $router->post('/winkels/create', [$this, 'create']);
        $router->get('/admin', [$this, 'index']);
        $router->post('/admin/create', [$this, 'create']);
        $router->get('/api/get_winkels', [$this, 'get_winkels']);
        $router->get('/api/get_categories', [$this, 'get_categories']);
        $router->get('/api/get_fotos', [$this, 'get_fotos']);
        $router->get('/winkel/{id}', [$this, 'winkel_detail']);
        $router->get('/api/get_winkel/{id}', [$this, 'get_winkel_detail']);
        $router->get('/api/get_openingstijden/{id}', [$this, 'get_openingstijden']);
        $router->post('/api/save_openingstijden', [$this, 'save_openingstijden']);
        $this->db = new databaseController();
    }

    public function get_openingstijden($id)
    {
        header("Content-Type: application/json");
        $sql = "SELECT * FROM winkel_openingstijden 
            WHERE winkel_id = ? 
            ORDER BY FIELD(dag, 'Maandag','Dinsdag','Woensdag','Donderdag','Vrijdag','Zaterdag','Zondag')";
        $result = $this->db->read($sql, [$id]);
        echo json_encode(["status" => "success", "data" => $result]);
    }
    public function save_openingstijden()
    {
        header("Content-Type: application/json");
        $data = json_decode(file_get_contents("php://input"), true);
        $winkel_id = $data['winkel_id'] ?? null;
        $tijden = $data['tijden'] ?? [];

        if (!$winkel_id) {
            echo json_encode(["status" => "error", "message" => "Winkel ID ontbreekt"]);
            return;
        }

        $this->db->save("DELETE FROM winkel_openingstijden WHERE winkel_id = ?", [$winkel_id]);

        foreach ($tijden as $t) {
            $sql = "INSERT INTO winkel_openingstijden (winkel_id, dag, open_tijd, sluit_tijd, gesloten) VALUES (?, ?, ?, ?, ?)";
            $this->db->save($sql, [
                $winkel_id,
                $t['dag'],
                $t['gesloten'] ? null : $t['open'],
                $t['gesloten'] ? null : $t['sluit'],
                $t['gesloten'] ? 1 : 0
            ]);
        }

        echo json_encode(["status" => "success", "message" => "Openingstijden opgeslagen"]);
    }

    public function get_winkel_detail($id)
    {
        header("Content-Type: application/json");

        $sql = "SELECT w.*, wc.category_name, GROUP_CONCAT(wi.image_path) as fotos
            FROM winkels w
            LEFT JOIN winkel_categories wc ON w.category_id = wc.category_id
            LEFT JOIN winkel_images wi ON w.winkel_id = wi.winkel_id
            WHERE w.winkel_id = ?
            GROUP BY w.winkel_id";
        $result = $this->db->read($sql, [$id]);
        $tijdenSql = "SELECT * FROM winkel_openingstijden WHERE winkel_id = ? ORDER BY FIELD(dag, 'Maandag','Dinsdag','Woensdag','Donderdag','Vrijdag','Zaterdag','Zondag')";
        $openingstijden = $this->db->read($tijdenSql, [$id]);

        if (empty($result)) {
            echo json_encode(["status" => "error", "message" => "Niet gevonden"]);
            return;
        }

        echo json_encode(["status" => "success", "data" => $result[0]]);
    }

    public function winkel_detail($id)
    {
        $sql = "SELECT w.*, wc.category_name, GROUP_CONCAT(wi.image_path) as fotos
            FROM winkels w
            LEFT JOIN winkel_categories wc ON w.category_id = wc.category_id
            LEFT JOIN winkel_images wi ON w.winkel_id = wi.winkel_id
            WHERE w.winkel_id = ?
            GROUP BY w.winkel_id";
        $result = $this->db->read($sql, [$id]);

        if (empty($result)) {
            http_response_code(404);
            echo "Winkel niet gevonden";
            return;
        }

        $winkel = $result[0];

        $tijdenSql = "SELECT * FROM winkel_openingstijden 
                  WHERE winkel_id = ? 
                  ORDER BY FIELD(dag, 'Maandag','Dinsdag','Woensdag','Donderdag','Vrijdag','Zaterdag','Zondag')";
        $openingstijden = $this->db->read($tijdenSql, [$id]);

        require __DIR__ . '/../public/winkel_detail.php';
    }

    public function index()
    {
        echo "Debug: winkelsController index called\n";
        require __DIR__ . '/../public/winkels.php';
    }
    public function create()
    {
        header("Content-Type: application/json");

        $winkelnaam = $_POST['winkel_name'] ?? '';
        $categorie = $_POST['category_id'] ?? '';
        $description = $_POST['description'] ?? '';
        $phone = $_POST['phone'] ?? '';
        $email = $_POST['email'] ?? '';
        $website = $_POST['website'] ?? '';
        $location = $_POST['location'] ?? '';

        if (empty($winkelnaam)) {
            echo json_encode(["status" => "error", "message" => "Winkelnaam ontbreekt"]);
            exit;
        }

        // 1. EERST uploads verwerken
        $uploadDir = __DIR__ . '/../uploads/';
        if (!is_dir($uploadDir)) {
            mkdir($uploadDir, 0777, true);
        }

        $image = '';
        if (!empty($_FILES['cover_image']['name'])) {
            $image = 'uploads/' . basename($_FILES['cover_image']['name']);
            move_uploaded_file($_FILES['cover_image']['tmp_name'], $uploadDir . basename($_FILES['cover_image']['name']));
        }

        $logo = '';
        if (!empty($_FILES['logo']['name'])) {
            $logo = 'uploads/' . basename($_FILES['logo']['name']);
            move_uploaded_file($_FILES['logo']['tmp_name'], $uploadDir . basename($_FILES['logo']['name']));
        }

        // 2. DAN opslaan in database
        $sql = "INSERT INTO winkels (winkel_name, category_id, description, logo, cover_image, phone, email, website, location) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        $result = $this->db->save($sql, [$winkelnaam, $categorie, $description, $logo, $image, $phone, $email, $website, $location]);

        $newWinkelId = $this->db->lastInsertId();

        // 3. Foto opslaan in winkel_images
        $result_foto = true;
        if (!empty($image)) {
            $sql = "INSERT INTO winkel_images (winkel_id, image_path) VALUES (?, ?)";
            $result_foto = $this->db->save($sql, [$newWinkelId, $image]);
        }

        if ($result) {
            echo json_encode(["status" => "success", "message" => "Winkel succesvol aangemaakt"]);
        } else {
            echo json_encode(["status" => "error", "message" => "Er is een fout opgetreden bij het opslaan"]);
        }
    }

    public function get_categories()
    {
        header("Content-Type: application/json");

        $sql = "SELECT category_id, category_name FROM winkel_categories";
        $categories = $this->db->read($sql);

        echo json_encode([
            "status" => "success",
            "data" => $categories
        ]);
    }

    public function get_winkels()
    {
        header("Content-Type: application/json");

        $sql = "SELECT w.*, GROUP_CONCAT(wi.image_path) as fotos 
            FROM winkels w 
            LEFT JOIN winkel_images wi ON w.winkel_id = wi.winkel_id 
            GROUP BY w.winkel_id";
        $winkels = $this->db->read($sql);

        echo json_encode([
            "status" => "success",
            "data" => $winkels
        ]);
    }

    public function get_fotos()
    {
        header("Content-Type: application/json");

        $sql = "SELECT * FROM winkel_images";
        $fotos = $this->db->read($sql);

        echo json_encode([
            "status" => "success",
            "data" => $fotos
        ]);
    }

}